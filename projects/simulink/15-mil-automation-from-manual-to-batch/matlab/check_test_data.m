function results = check_test_data()
%CHECK_TEST_DATA Validate the teaching CSV scenarios and assessment points.
% This checks CSV consistency and the independent reference rule only.
% It does NOT execute a Simulink model and is NOT a MIL test.

    projectRoot = fileparts(fileparts(mfilename('fullpath')));
    scenarioFile = fullfile(projectRoot, 'data', 'test_sequence_scenarios.csv');
    checkpointFile = fullfile(projectRoot, 'data', 'assessment_checkpoints.csv');

    scenarios = readtable(scenarioFile, 'TextType', 'string');
    checkpoints = readtable(checkpointFile, 'TextType', 'string');

    requiredScenarioVars = ["ScenarioID","ScenarioName","StartTime_s", ...
        "EndTime_s","FaultFlag","EnableRequest","ExpectedOutput"];
    requiredCheckpointVars = ["AssessmentID","ScenarioID","CheckTime_s", ...
        "ExpectedOutput","Description"];

    assert(all(ismember(requiredScenarioVars, string(scenarios.Properties.VariableNames))), ...
        'Scenario CSV is missing required columns.');
    assert(all(ismember(requiredCheckpointVars, string(checkpoints.Properties.VariableNames))), ...
        'Checkpoint CSV is missing required columns.');
    assert(height(scenarios) == 4, 'Expected exactly four teaching scenarios.');
    assert(height(checkpoints) == 4, 'Expected exactly four assessment checkpoints.');

    assert(all(ismember(scenarios.FaultFlag, [0 1])), ...
        'FaultFlag must contain only 0 or 1.');
    assert(all(ismember(scenarios.EnableRequest, [0 1])), ...
        'EnableRequest must contain only 0 or 1.');
    assert(all(ismember(scenarios.ExpectedOutput, [0 1])), ...
        'ExpectedOutput must contain only 0 or 1.');

    assert(all(scenarios.StartTime_s < scenarios.EndTime_s), ...
        'Each scenario must have StartTime_s < EndTime_s.');

    for k = 2:height(scenarios)
        assert(scenarios.StartTime_s(k) == scenarios.EndTime_s(k-1), ...
            'Scenario time intervals must be contiguous and ordered.');
    end

    calculatedOutput = vcu_enable_reference( ...
        scenarios.FaultFlag, scenarios.EnableRequest);
    referencePass = calculatedOutput == scenarios.ExpectedOutput;

    assert(all(referencePass), ...
        'At least one scenario ExpectedOutput does not match the reference rule.');

    checkpointPass = false(height(checkpoints), 1);
    for k = 1:height(checkpoints)
        scenarioIndex = find(scenarios.ScenarioID == checkpoints.ScenarioID(k), 1);
        assert(~isempty(scenarioIndex), ...
            'A checkpoint references a ScenarioID that does not exist.');

        t = checkpoints.CheckTime_s(k);
        inInterval = t >= scenarios.StartTime_s(scenarioIndex) && ...
            t < scenarios.EndTime_s(scenarioIndex);
        sameExpected = checkpoints.ExpectedOutput(k) == ...
            scenarios.ExpectedOutput(scenarioIndex);
        checkpointPass(k) = inInterval && sameExpected;
    end

    assert(all(checkpointPass), ...
        'At least one assessment checkpoint does not match its scenario.');

    results = table( ...
        scenarios.ScenarioID, scenarios.ScenarioName, ...
        scenarios.ExpectedOutput, calculatedOutput, referencePass, ...
        'VariableNames', {'ScenarioID','ScenarioName','ExpectedOutput', ...
        'ReferenceOutput','ReferenceLogicCheckPass'});

    outputDir = fullfile(projectRoot, 'outputs');
    if ~exist(outputDir, 'dir')
        mkdir(outputDir);
    end
    outputFile = fullfile(outputDir, 'MATLAB_Data_Check_Result.csv');
    writetable(results, outputFile);

    fprintf('PASS: %d teaching scenarios match the reference logic.\n', height(scenarios));
    fprintf('PASS: %d assessment checkpoints match their scenario intervals.\n', height(checkpoints));
    fprintf('MATLAB data-check report: %s\n', outputFile);
    fprintf(['NOTE: This checks the MATLAB reference rule and CSV data only. ', ...
        'It does not run Simulink or prove MIL.\n']);
end
