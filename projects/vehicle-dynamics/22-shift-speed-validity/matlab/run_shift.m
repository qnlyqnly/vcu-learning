function run_shift
% MATLAB R2022b. Sample number is not elapsed time.
test_driveline
% Figure 8: hold wheel speed constant. Only circumference changes.
C = [3.194 3.288 3.409];
V = zeros(size(C));
for j = 1:numel(C)
    [~,V(j)] = driveline(2500,2,C(j),300,.95,true);
end
assert(all(abs(V-[38.328 39.456 40.908]) < 1e-9))
figure('Color','w','Name','Fig 8 - 200 rpm')
bar(V)
xticks(1:3)
xticklabels({'3.194','3.288','3.409'})
xlabel('Rolling circumference (m)')
ylabel('Speed (km/h)')
ylim([0 46])
text(1:3,V+1,compose('%.3f',V),'HorizontalAlignment','center')
% Figure 9: wheel reference is independent of motor speed.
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
assert(isequal(valid, logical([1 1 0 0 0 0 1 1])))
assert(all(isnan(speed(~valid))) && all(abs(speed(valid)-38.328)<1e-9))
shaftKW = motor .* rpm / 9550;
forceN = torque / 0.5083;
disp(table(sample',shaftKW',forceN','VariableNames',{'Sample','MotorKW','ForceN'}))
leftRight = [180 220];
assert(mean(leftRight) == 200)
figure('Color','w','Name','Fig 9 - gear change')
tiledlayout(3,1)
nexttile
plot(sample,rpm,'o-','LineWidth',2)
ylabel('Motor (rpm)')
grid on
nexttile
plot(sample,mean(leftRight)*ones(size(rpm)),'o-','LineWidth',2)
ylabel('Mean wheel (rpm)')
grid on
nexttile
plot(sample,200*3.194*0.06*ones(size(rpm)),'k--', ...
    sample,speed,'o-','LineWidth',2)
hold on
plot([4 4],3200*3.194*0.06./[20 12.5],'rx','MarkerSize',10)
ylabel('Speed (km/h)')
xlabel('Sample (3 to 6 in neutral)')
legend('Assumed reference','Valid estimate','Wrong ratio in neutral','Location','eastoutside')
grid on
end
