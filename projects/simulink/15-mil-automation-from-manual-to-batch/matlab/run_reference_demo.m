% RUN_REFERENCE_DEMO
% Run the MATLAB-native CSV and reference-logic check.
% This script does NOT run a Simulink model and is NOT a MIL test.

projectRoot = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(projectRoot, 'matlab'));

results = check_test_data();
disp(results);

disp('MATLAB reference/data check completed. This is not a Simulink MIL result.');
