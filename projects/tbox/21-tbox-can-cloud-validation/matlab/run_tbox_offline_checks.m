function report = run_tbox_offline_checks(projectRoot)
%RUN_TBOX_OFFLINE_CHECKS 检查虚构0x321车速帧和停发状态。
% 本脚本只处理独立设计的离线教学数据，不连接CAN设备或云平台。

    arguments
        projectRoot (1, 1) string
    end

    caseFile = fullfile(projectRoot, "data", "speed_test_cases.csv");
    if ~isfile(caseFile)
        error("TboxDemo:FileNotFound", "找不到测试数据：%s", caseFile)
    end

    cases = readtable(caseFile, "TextType", "string");
    requiredColumns = ["case_id", "phase", "time_s", "frame_present", ...
        "target_speed_kmh", "byte0_hex", "byte1_hex", ...
        "expected_decoded_speed_kmh", "expected_status"];
    assertColumns(cases, requiredColumns);

    actualSpeed = NaN(height(cases), 1);
    actualStatus = strings(height(cases), 1);
    casePass = false(height(cases), 1);
    encodePass = false(height(cases), 1);

    for k = 1:height(cases)
        if cases.frame_present(k) == 0
            actualStatus(k) = "no_frame";
            noBytes = ismissing(cases.byte0_hex(k)) && ismissing(cases.byte1_hex(k));
            casePass(k) = noBytes ...
                && isnan(cases.expected_decoded_speed_kmh(k)) ...
                && cases.expected_status(k) == "no_frame";
            continue
        end

        byte0 = parseHexByte(cases.byte0_hex(k), cases.case_id(k));
        byte1 = parseHexByte(cases.byte1_hex(k), cases.case_id(k));
        frame = zeros(1, 8, "uint8");
        frame(1:2) = [byte0, byte1];
        actualSpeed(k) = decode_vehicle_speed(frame);

        if cases.phase(k) == "normal_sequence"
            actualStatus(k) = "valid";
            encoded = encode_vehicle_speed(cases.target_speed_kmh(k));
            encodePass(k) = isequal(encoded(1, 1:2), frame(1:2));
        elseif cases.phase(k) == "reversed_bytes"
            actualStatus(k) = "reversed_bytes";
            encodePass(k) = true; % 反序用例故意不等于目标车速的正确编码。
        else
            error("TboxDemo:UnknownPhase", "未知测试阶段：%s", cases.phase(k))
        end

        speedMatches = abs(actualSpeed(k) ...
            - cases.expected_decoded_speed_kmh(k)) < 1e-9;
        casePass(k) = speedMatches ...
            && actualStatus(k) == cases.expected_status(k) ...
            && encodePass(k);
    end

    if ~all(casePass)
        failedCases = cases.case_id(~casePass);
        error("TboxDemo:CaseFailed", "以下用例不一致：%s", ...
            strjoin(failedCases, "、"))
    end

    outputDir = fullfile(projectRoot, "output");
    if ~isfolder(outputDir)
        mkdir(outputDir)
    end

    results = table(cases.case_id, cases.phase, cases.time_s, ...
        cases.frame_present, cases.expected_decoded_speed_kmh, ...
        actualSpeed, actualStatus, casePass, ...
        "VariableNames", {"case_id", "phase", "time_s", ...
        "frame_present", "expected_speed_kmh", "actual_speed_kmh", ...
        "actual_status", "pass"});
    writetable(results, fullfile(outputDir, "offline_check_results.csv"));

    normalRows = cases.phase == "normal_sequence";
    reverseRows = cases.phase == "reversed_bytes";
    stopRows = cases.phase == "frame_stopped";

    fig = figure("Visible", "off", "Color", "white");
    stairs(cases.time_s(normalRows), actualSpeed(normalRows), ...
        "-o", "LineWidth", 1.8, "MarkerSize", 5);
    hold on
    plot(cases.time_s(reverseRows), actualSpeed(reverseRows), ...
        "x", "LineWidth", 2, "MarkerSize", 9);
    xline(cases.time_s(stopRows), "--", "目标帧停发", ...
        "LabelOrientation", "horizontal");
    grid on
    xlabel("相对时间 / s");
    ylabel("独立解码车速 / km/h");
    legend("正常序列", "反序字节", "Location", "best");
    exportgraphics(fig, fullfile(outputDir, ...
        "simulated_speed_curve.png"), "Resolution", 150);
    close(fig)

    normalCount = sum(normalRows);
    report = table(height(cases), sum(casePass), normalCount, ...
        sum(encodePass(normalRows)), actualSpeed(reverseRows), sum(stopRows), ...
        "VariableNames", {"case_count", "pass_count", ...
        "normal_case_count", "normal_encode_pass_count", ...
        "reversed_speed_kmh", "stopped_case_count"});

    fprintf("全部离线用例：%d/%d 一致\n", sum(casePass), height(cases));
    fprintf("正常序列编解码：%d/%d 一致\n", ...
        sum(encodePass(normalRows)), normalCount);
    fprintf("反序测试：0E 10 -> %.2f km/h\n", actualSpeed(reverseRows));
    fprintf("停发测试：未生成车速值\n");
    disp(report)
end

function value = parseHexByte(textValue, caseId)
    if ismissing(textValue) || strlength(strtrim(textValue)) ~= 2
        error("TboxDemo:InvalidHexByte", "%s 的十六进制字节格式错误。", caseId)
    end
    valueDouble = hex2dec(char(strtrim(textValue)));
    if ~isfinite(valueDouble) || valueDouble < 0 || valueDouble > 255
        error("TboxDemo:ByteOutOfRange", "%s 存在超出00到FF的字节。", caseId)
    end
    value = uint8(valueDouble);
end

function assertColumns(inputTable, requiredColumns)
    actualColumns = string(inputTable.Properties.VariableNames);
    missingColumns = setdiff(requiredColumns, actualColumns);
    if ~isempty(missingColumns)
        error("TboxDemo:MissingColumn", "测试数据缺少字段：%s", ...
            strjoin(missingColumns, "、"))
    end
end

