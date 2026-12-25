function run_shift
% MATLAB R2022b. Sample number is not elapsed time.
test_driveline
rpm = [4000 4000 3650 3200 2800 2500 2500 2500];
gear = [1 1 0 0 0 0 2 2];
motor = [300 0 0 0 0 0 0 300];
sample = 1:numel(rpm);
speed = nan(size(rpm));
torque = speed;
valid = false(size(rpm));
for k = sample
    [~,speed(k),torque(k),valid(k)] = driveline(rpm(k),gear(k),3.194,motor(k),0.95);
end
disp(table(sample',rpm',gear',valid',speed',torque','VariableNames', ...
    {'Sample','MotorRPM','Gear','Valid','SpeedKmh','AxleNm'}))
figure('Color','w')
tiledlayout(2,1)
nexttile
plot(sample,rpm,'o-','LineWidth',2)
ylabel('Motor (rpm)')
grid on
nexttile
plot(sample,200*3.194*0.06*ones(size(rpm)),'k--', ...
    sample,speed,'o-','LineWidth',2)
hold on
plot(4,3200*3.194*0.06./[20 12.5],'rx','MarkerSize',10)
ylabel('Speed (km/h)')
xlabel('Sample (3 to 6 in neutral)')
legend('Assumed reference','Valid estimate','Wrong ratio in neutral','Location','eastoutside')
grid on
end
