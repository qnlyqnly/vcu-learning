function summary = check_io_signal_catalog(catalogFile, rulesFile)
%CHECK_IO_SIGNAL_CATALOG 检查虚构VCU输入输出信号清单。
%
% 本脚本只检查CSV结构、方向和示例范围，不连接真实控制器或CAN总线。

    arguments
        catalogFile (1, 1) string
        rulesFile (1, 1) string
    end

    if ~isfile(catalogFile)
        error("VcuIoDemo:CatalogNotFound", "找不到信号清单：%s", catalogFile);
    end
    if ~isfile(rulesFile)
        error("VcuIoDemo:RulesNotFound", "找不到接口规则：%s", rulesFile);
    end

    catalog = readtable(catalogFile, "TextType", "string");
    rules = readtable(rulesFile, "TextType", "string");

    requiredCatalogColumns = ["variable_name", "interface_type", "direction", ...
        "minimum", "maximum", "sample_value"];
    requiredRuleColumns = ["interface_type", "expected_direction"];

    assertColumns(catalog, requiredCatalogColumns, "信号清单");
    assertColumns(rules, requiredRuleColumns, "接口规则");

    if height(catalog) ~= 12
        error("VcuIoDemo:UnexpectedSignalCount", ...
            "应读到12条虚构信号，实际读到%d条。", height(catalog));
    end

    [typeFound, ruleRow] = ismember(catalog.interface_type, rules.interface_type);
    if ~all(typeFound)
        unknownTypes = unique(catalog.interface_type(~typeFound));
        error("VcuIoDemo:UnknownInterfaceType", ...
            "存在未定义接口类型：%s", strjoin(unknownTypes, "、"));
    end

    expectedDirection = rules.expected_direction(ruleRow);
    directionMatches = catalog.direction == expectedDirection;
    if ~all(directionMatches)
        failedSignals = catalog.variable_name(~directionMatches);
        error("VcuIoDemo:DirectionMismatch", ...
            "以下信号的接口类型与方向不一致：%s", strjoin(failedSignals, "、"));
    end

    if numel(unique(catalog.variable_name)) ~= height(catalog)
        error("VcuIoDemo:DuplicateVariable", "信号清单中存在重复变量名。");
    end

    rangeValid = isfinite(catalog.sample_value) & ...
        catalog.minimum <= catalog.sample_value & ...
        catalog.sample_value <= catalog.maximum;
    if ~all(rangeValid)
        failedSignals = catalog.variable_name(~rangeValid);
        error("VcuIoDemo:SampleOutOfRange", ...
            "以下信号的示例值超出虚构范围：%s", strjoin(failedSignals, "、"));
    end

    interfaceType = rules.interface_type;
    expectedDirection = rules.expected_direction;
    signalCount = zeros(height(rules), 1);
    for k = 1:height(rules)
        signalCount(k) = sum(catalog.interface_type == interfaceType(k));
    end

    summary = table(interfaceType, expectedDirection, signalCount);
    disp(summary);
    fprintf("检查完成：12条虚构信号的接口方向、变量名和示例范围均一致。\n");
end

function assertColumns(inputTable, requiredColumns, tableName)
    actualColumns = string(inputTable.Properties.VariableNames);
    missingColumns = setdiff(requiredColumns, actualColumns);
    if ~isempty(missingColumns)
        error("VcuIoDemo:MissingColumn", ...
            "%s缺少字段：%s", tableName, strjoin(missingColumns, "、"));
    end
end
