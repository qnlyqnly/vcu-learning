function report = run_uds_offline_checks(projectRoot)
%RUN_UDS_OFFLINE_CHECKS 检查虚构UDS响应、VIN多帧和DTC状态位。
%
% 本脚本只处理项目内独立设计的离线数据，不连接真实ECU或CAN总线。

    arguments
        projectRoot (1, 1) string
    end

    responseFile = fullfile(projectRoot, "data", "response_cases.csv");
    vinFrameFile = fullfile(projectRoot, "data", "vin_multiframe_frames.csv");
    expectedFile = fullfile(projectRoot, "data", "expected_results.csv");
    dtcFile = fullfile(projectRoot, "data", "dtc_status_cases.csv");

    requiredFiles = [responseFile, vinFrameFile, expectedFile, dtcFile];
    for k = 1:numel(requiredFiles)
        if ~isfile(requiredFiles(k))
            error("UdsOffline:FileNotFound", "找不到文件：%s", requiredFiles(k));
        end
    end

    responseCases = readtable(responseFile, "TextType", "string");
    assertColumns(responseCases, ...
        ["request_hex", "response_hex", "expected_classification"], ...
        "响应测试表");

    actualClassification = strings(height(responseCases), 1);
    for k = 1:height(responseCases)
        requestBytes = hexToBytes(responseCases.request_hex(k));
        responseText = strtrim(responseCases.response_hex(k));

        if responseText == "NONE"
            actualClassification(k) = "no_response";
            continue;
        end

        responseBytes = hexToBytes(responseText);
        if responseBytes(1) == hex2dec("7F")
            if numel(responseBytes) < 3
                error("UdsOffline:ShortNegativeResponse", ...
                    "%s 的否定响应少于3字节。", responseCases.case_id(k));
            end
            if responseBytes(2) ~= requestBytes(1)
                error("UdsOffline:SidEchoMismatch", ...
                    "%s 的否定响应未回显原请求SID。", responseCases.case_id(k));
            end

            nrc = responseBytes(3);
            if nrc == hex2dec("78")
                actualClassification(k) = "pending";
            elseif nrc == hex2dec("34")
                actualClassification(k) = "negative_authentication";
            elseif nrc == hex2dec("31")
                actualClassification(k) = "negative_out_of_range";
            else
                actualClassification(k) = "negative_other";
            end
        else
            expectedPositiveSid = requestBytes(1) + hex2dec("40");
            if responseBytes(1) ~= expectedPositiveSid
                error("UdsOffline:PositiveSidMismatch", ...
                    "%s 的肯定响应SID不等于请求SID加0x40。", responseCases.case_id(k));
            end
            actualClassification(k) = "positive";
        end
    end

    classificationPass = actualClassification == responseCases.expected_classification;
    if ~all(classificationPass)
        failedCases = responseCases.case_id(~classificationPass);
        error("UdsOffline:ClassificationMismatch", ...
            "以下响应分类不一致：%s", strjoin(failedCases, "、"));
    end

    vinFrames = readtable(vinFrameFile, "TextType", "string");
    assertColumns(vinFrames, ["frame_type", "frame_hex"], "VIN多帧表");

    payload = uint8.empty(1, 0);
    declaredLength = NaN;
    expectedSequence = 1;

    for k = 1:height(vinFrames)
        frameType = vinFrames.frame_type(k);
        frameBytes = hexToBytes(vinFrames.frame_hex(k));

        if frameType == "FF"
            if bitshift(frameBytes(1), -4) ~= 1
                error("UdsOffline:InvalidFirstFrame", "首帧PCI不是FF类型。");
            end
            declaredLength = double(bitand(uint16(frameBytes(1)), uint16(15))) * 256 ...
                + double(frameBytes(2));
            payload = [payload, frameBytes(3:end)]; %#ok<AGROW>
        elseif frameType == "CF"
            if bitshift(frameBytes(1), -4) ~= 2
                error("UdsOffline:InvalidConsecutiveFrame", "连续帧PCI不是CF类型。");
            end
            sequenceNumber = double(bitand(frameBytes(1), uint8(15)));
            if sequenceNumber ~= expectedSequence
                error("UdsOffline:SequenceMismatch", ...
                    "连续帧序号应为%d，实际为%d。", expectedSequence, sequenceNumber);
            end
            expectedSequence = mod(expectedSequence + 1, 16);
            payload = [payload, frameBytes(2:end)]; %#ok<AGROW>
        elseif frameType == "FC"
            if bitshift(frameBytes(1), -4) ~= 3
                error("UdsOffline:InvalidFlowControl", "流控帧PCI不是FC类型。");
            end
        else
            error("UdsOffline:UnknownFrameType", "未知帧类型：%s", frameType);
        end
    end

    if isnan(declaredLength) || numel(payload) < declaredLength
        error("UdsOffline:IncompletePayload", "多帧数据不足以满足首帧声明长度。");
    end
    payload = payload(1:declaredLength);

    expectedResults = readtable(expectedFile, "TextType", "string");
    expectedVin = getExpectedValue(expectedResults, "expected_vin");
    expectedLength = str2double(getExpectedValue(expectedResults, "expected_payload_length"));
    expectedPrefix = hexToBytes(getExpectedValue(expectedResults, "expected_positive_prefix"));

    if declaredLength ~= expectedLength
        error("UdsOffline:PayloadLengthMismatch", ...
            "首帧声明长度为%d，期望为%d。", declaredLength, expectedLength);
    end
    if ~isequal(payload(1:numel(expectedPrefix)), expectedPrefix)
        error("UdsOffline:PositivePrefixMismatch", "VIN响应SID或DID不正确。");
    end

    decodedVin = string(char(payload(numel(expectedPrefix) + 1:end)));
    if decodedVin ~= expectedVin
        error("UdsOffline:VinMismatch", ...
            "解析VIN为%s，期望为%s。", decodedVin, expectedVin);
    end

    dtcCases = readtable(dtcFile, "TextType", "string");
    assertColumns(dtcCases, ...
        ["status_hex", "expected_confirmed", "expected_test_failed"], ...
        "DTC状态表");

    confirmed = zeros(height(dtcCases), 1);
    testFailed = zeros(height(dtcCases), 1);
    for k = 1:height(dtcCases)
        statusText = erase(lower(dtcCases.status_hex(k)), "0x");
        statusByte = uint8(hex2dec(statusText));
        confirmed(k) = bitget(statusByte, 4);
        testFailed(k) = bitget(statusByte, 1);
    end

    dtcPass = confirmed == dtcCases.expected_confirmed ...
        & testFailed == dtcCases.expected_test_failed;
    if ~all(dtcPass)
        error("UdsOffline:DtcStatusMismatch", "DTC状态位期望与计算不一致。");
    end

    report = table(height(responseCases), string(decodedVin), declaredLength, ...
        height(dtcCases), ...
        "VariableNames", {"response_case_count", "decoded_vin", ...
        "payload_length", "dtc_case_count"});

    fprintf("响应分类：%d/%d 一致\n", sum(classificationPass), height(responseCases));
    fprintf("ISO-TP应用层长度：%d Byte\n", declaredLength);
    fprintf("VIN：%s\n", decodedVin);
    fprintf("DTC状态位：%d/%d 一致\n", sum(dtcPass), height(dtcCases));
    disp(report);
end

function bytes = hexToBytes(hexText)
    tokens = split(strtrim(hexText));
    tokens(tokens == "") = [];
    if isempty(tokens)
        error("UdsOffline:EmptyHex", "十六进制字符串为空。");
    end
    values = hex2dec(tokens);
    if any(values < 0 | values > 255)
        error("UdsOffline:ByteOutOfRange", "存在超出00到FF的字节。");
    end
    bytes = reshape(uint8(values), 1, []);
end

function assertColumns(inputTable, requiredColumns, tableName)
    actualColumns = string(inputTable.Properties.VariableNames);
    missingColumns = setdiff(requiredColumns, actualColumns);
    if ~isempty(missingColumns)
        error("UdsOffline:MissingColumn", ...
            "%s缺少字段：%s", tableName, strjoin(missingColumns, "、"));
    end
end

function value = getExpectedValue(expectedTable, itemName)
    row = expectedTable.item == itemName;
    if sum(row) ~= 1
        error("UdsOffline:ExpectedValueMissing", ...
            "期望结果表中%s应且仅应出现一次。", itemName);
    end
    value = expectedTable.expected_value(row);
end
