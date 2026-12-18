function report = run_can_abnormal_checks(projectRoot)
%RUN_CAN_ABNORMAL_CHECKS 检查虚构CAN终端、反射、电压与VCU超时数据。
%
% 本脚本只处理项目内独立设计的离线数据，不连接真实车辆或控制器。

    arguments
        projectRoot (1, 1) string
    end

    termination = readtable(fullfile(projectRoot, "data", ...
        "termination_parallel_cases.csv"), "TextType", "string");
    reflection = readtable(fullfile(projectRoot, "data", ...
        "reflection_cases.csv"), "TextType", "string");
    voltage = readtable(fullfile(projectRoot, "data", ...
        "differential_common_mode_cases.csv"), "TextType", "string");
    timeline = readtable(fullfile(projectRoot, "data", ...
        "vcu_valid_update_timeline.csv"), "TextType", "string");
    comparison = readtable(fullfile(projectRoot, "data", ...
        "route_ferrite_comparison.csv"), "TextType", "string");

    assertColumns(termination, ...
        ["r1_ohm", "r2_ohm", "r3_ohm", "expected_parallel_ohm"], "终端并联表");
    assertColumns(reflection, ...
        ["z0_ohm", "z_load_ohm", "expected_gamma"], "反射系数表");
    assertColumns(voltage, ...
        ["can_h_v", "can_l_v", "expected_vdiff_v", "expected_vcm_v"], "电压表");
    assertColumns(timeline, ...
        ["time_ms", "frame_arrived", "data_valid", ...
        "last_valid_age_ms", "expected_timeout"], "VCU时间线");
    assertColumns(comparison, ...
        ["group_id", "route_state", "ferrite_installed", ...
        "test_duration_s", "error_frame_count", "common_mode_vpp_v", ...
        "valid_update_count", "timeout_count"], "走线磁环对照表");

    terminationPass = false(height(termination), 1);
    for k = 1:height(termination)
        resistors = [termination.r1_ohm(k), termination.r2_ohm(k), ...
            termination.r3_ohm(k)];
        resistors = resistors(isfinite(resistors) & resistors > 0);
        actual = 1 / sum(1 ./ resistors);
        terminationPass(k) = abs(actual - termination.expected_parallel_ohm(k)) < 1e-9;
    end
    requireAll(terminationPass, termination.case_id, "终端并联结果不一致");

    reflectionPass = false(height(reflection), 1);
    for k = 1:height(reflection)
        z0 = reflection.z0_ohm(k);
        zLoad = reflection.z_load_ohm(k);
        if zLoad == -1
            actual = 1; % 本练习用-1表示开路，Gamma取极限+1。
        else
            actual = (zLoad - z0) / (zLoad + z0);
        end
        reflectionPass(k) = abs(actual - reflection.expected_gamma(k)) < 1e-9;
    end
    requireAll(reflectionPass, reflection.case_id, "反射系数结果不一致");

    actualVdiff = voltage.can_h_v - voltage.can_l_v;
    actualVcm = (voltage.can_h_v + voltage.can_l_v) / 2;
    voltagePass = abs(actualVdiff - voltage.expected_vdiff_v) < 1e-12 ...
        & abs(actualVcm - voltage.expected_vcm_v) < 1e-12;
    requireAll(voltagePass, voltage.case_id, "差分或共模电压结果不一致");

    timeoutThresholdMs = 100; % 虚构门限，不对应真实项目。
    lastValidTimeMs = NaN;
    actualAgeMs = NaN(height(timeline), 1);
    actualTimeout = false(height(timeline), 1);
    for k = 1:height(timeline)
        if timeline.frame_arrived(k) == 1 && timeline.data_valid(k) == 1
            lastValidTimeMs = timeline.time_ms(k);
        end
        if isfinite(lastValidTimeMs)
            actualAgeMs(k) = timeline.time_ms(k) - lastValidTimeMs;
            actualTimeout(k) = actualAgeMs(k) >= timeoutThresholdMs;
        else
            actualAgeMs(k) = Inf;
            actualTimeout(k) = true;
        end
    end
    timelinePass = abs(actualAgeMs - timeline.last_valid_age_ms) < 1e-12 ...
        & actualTimeout == logical(timeline.expected_timeout);
    requireAll(timelinePass, string(timeline.time_ms), "VCU有效更新超时结果不一致");

    expectedGroups = ["A"; "B"; "C"; "D"];
    if ~isequal(sort(comparison.group_id), expectedGroups)
        error("CanAbnormal:ComparisonGroups", "走线/磁环对照组必须包含A、B、C、D。")
    end
    if any(comparison.test_duration_s <= 0) || ...
            any(comparison.error_frame_count < 0) || ...
            any(comparison.common_mode_vpp_v < 0) || ...
            any(comparison.valid_update_count < 0) || ...
            any(comparison.timeout_count < 0)
        error("CanAbnormal:ComparisonRange", "走线/磁环对照表包含无效负值。")
    end

    report = table(sum(terminationPass), sum(reflectionPass), ...
        sum(voltagePass), sum(timelinePass), ...
        "VariableNames", {"termination_pass", "reflection_pass", ...
        "voltage_pass", "timeline_pass"});

    fprintf("终端并联计算：%d/%d 一致\n", sum(terminationPass), height(termination));
    fprintf("反射系数计算：%d/%d 一致\n", sum(reflectionPass), height(reflection));
    fprintf("差分/共模计算：%d/%d 一致\n", sum(voltagePass), height(voltage));
    fprintf("VCU有效更新超时：%d/%d 一致\n", sum(timelinePass), height(timeline));
    fprintf("走线/磁环对照组：A/B/C/D 齐全\n");
    disp(report);
end

function assertColumns(inputTable, requiredColumns, tableName)
    actualColumns = string(inputTable.Properties.VariableNames);
    missingColumns = setdiff(requiredColumns, actualColumns);
    if ~isempty(missingColumns)
        error("CanAbnormal:MissingColumn", ...
            "%s缺少字段：%s", tableName, strjoin(missingColumns, "、"));
    end
end

function requireAll(passFlags, labels, messageText)
    if ~all(passFlags)
        failed = string(labels(~passFlags));
        error("CanAbnormal:CheckFailed", "%s：%s", ...
            messageText, strjoin(failed, "、"));
    end
end

