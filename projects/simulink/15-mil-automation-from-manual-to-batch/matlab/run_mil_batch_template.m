% RUN_MIL_BATCH_TEMPLATE
% Template for repeating an EXISTING, locally configured MIL Test Harness.
% This file does not create a Harness or configure Test Sequence/Assessment.
%
% Before running:
% 1) Manually run your Harness once and inspect the inputs/assessments.
% 2) Replace modelName with the actual model/Harness model name.
% 3) Start with runCount = 1. Increase only after one scripted run is correct.
% 4) Repeated runs of one fixed sequence do not equal different-scenario coverage.

modelName = 'REPLACE_WITH_YOUR_HARNESS_MODEL';
runCount = 1;  % Change to 3 after a successful single scripted run.

if strcmp(modelName, 'REPLACE_WITH_YOUR_HARNESS_MODEL')
    error('Edit modelName first: enter your actual Harness model name.');
end

if ~isscalar(runCount) || ~isfinite(runCount) || runCount < 1 || fix(runCount) ~= runCount
    error('runCount must be a positive integer.');
end

projectRoot = fileparts(fileparts(mfilename('fullpath')));
outputDir = fullfile(projectRoot, 'outputs');

if ~exist(outputDir, 'dir')
    mkdir(outputDir);
end

% Load the model if it is not already open.
if ~bdIsLoaded(modelName)
    load_system(modelName);
end

runNo = (1:runCount)';
total = nan(runCount, 1);
passed = nan(runCount, 1);
failed = nan(runCount, 1);
untested = nan(runCount, 1);

apiResult = strings(runCount, 1);
overallResult = strings(runCount, 1);
executionStatus = strings(runCount, 1);
errorMessage = strings(runCount, 1);

for k = 1:runCount
    try
        % Run the configured Harness model once.
        sim(modelName);

        % Read assessment results after the simulation.
        assessmentSet = sltest.getAssessments(modelName);
        summary = getSummary(assessmentSet);

        total(k) = summary.Total;
        passed(k) = summary.Passed;
        failed(k) = summary.Failed;
        untested(k) = summary.Untested;
        apiResult(k) = string(summary.Result);

        if summary.Total == 0
            overallResult(k) = "NO_ASSESSMENTS";
        elseif summary.Failed > 0 || summary.Untested > 0
            overallResult(k) = "NOT_PASS";
        elseif summary.Passed == summary.Total
            overallResult(k) = "PASS";
        else
            overallResult(k) = "CHECK";
        end

        executionStatus(k) = "COMPLETED";
        errorMessage(k) = "";

    catch ME
        executionStatus(k) = "ERROR";
        overallResult(k) = "ERROR";
        errorMessage(k) = string(ME.message);
    end
end

reportTable = table( ...
    runNo, total, passed, failed, untested, ...
    apiResult, overallResult, executionStatus, errorMessage, ...
    'VariableNames', ...
    {'RunNo', 'Total', 'Passed', 'Failed', 'Untested', ...
     'AssessmentAPIResult', 'OverallResult', 'ExecutionStatus', 'ErrorMessage'});

csvFile = fullfile(outputDir, 'MIL_Batch_Result.csv');
xlsxFile = fullfile(outputDir, 'MIL_Batch_Result.xlsx');

writetable(reportTable, csvFile);
writetable(reportTable, xlsxFile);

disp(reportTable);
fprintf('CSV report: %s\n', csvFile);
fprintf('Excel report: %s\n', xlsxFile);

% The model is intentionally left open for result inspection.
