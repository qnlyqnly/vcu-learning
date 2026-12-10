function report = check_calibration_demo(workbookFile)
%CHECK_CALIBRATION_DEMO 检查虚构在线参数和二维Map的表格完整性。
%
%   report = check_calibration_demo(workbookFile)
%
% 本脚本只读取本项目的教学工作簿，不连接A2L、标定上位机、ECU或实车。

    arguments
        workbookFile (1, 1) string
    end

    if ~isfile(workbookFile)
        error("CalibrationDemo:FileNotFound", ...
            "找不到工作簿：%s", workbookFile);
    end

    onlineTable = readtable(workbookFile, ...
        "Sheet", "在线标定", ...
        "Range", "B7:J13", ...
        "VariableNamingRule", "preserve");

    requiredColumns = ["参数名", "下限", "上限", "示例设定值"];
    missingColumns = setdiff(requiredColumns, string(onlineTable.Properties.VariableNames));
    if ~isempty(missingColumns)
        error("CalibrationDemo:MissingColumn", ...
            "在线标定表缺少列：%s", strjoin(missingColumns, "、"));
    end

    parameterCount = height(onlineTable);
    if parameterCount ~= 6
        error("CalibrationDemo:UnexpectedParameterCount", ...
            "应读到6个虚构参数，实际读到%d个。", parameterCount);
    end

    lowerLimit = onlineTable.("下限");
    upperLimit = onlineTable.("上限");
    setValue = onlineTable.("示例设定值");
    inRange = isfinite(setValue) & setValue >= lowerLimit & setValue <= upperLimit;

    if ~all(inRange)
        failedNames = string(onlineTable.("参数名")(~inRange));
        error("CalibrationDemo:OutOfRange", ...
            "以下虚构参数超出演示范围：%s", strjoin(failedNames, "、"));
    end

    mapValues = readmatrix(workbookFile, ...
        "Sheet", "Map标定", ...
        "Range", "C8:H12");

    if ~isequal(size(mapValues), [5, 6])
        error("CalibrationDemo:UnexpectedMapSize", ...
            "二维Map应为5×6，实际为%d×%d。", size(mapValues, 1), size(mapValues, 2));
    end

    if ~all(isfinite(mapValues(:)))
        error("CalibrationDemo:IncompleteMap", ...
            "二维Map中存在空值、NaN或无穷大。请检查黄色网格。");
    end

    report = table(parameterCount, nnz(inRange), numel(mapValues), ...
        VariableNames = ["在线参数数", "范围内参数数", "Map网格数"]);

    fprintf("检查完成：%d个在线参数均在演示范围内，Map包含%d个有效网格。\n", ...
        parameterCount, numel(mapValues));
    disp(report);
end
