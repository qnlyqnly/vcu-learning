function test_driveline
% Rows: TC02, TC03, extra circumference, TC05, TC01
% rpm, engaged gear, circumference (m), motor Nm, efficiency, expected outputs
cases = [
    4000 1 3.194 300 0.95 200 38.328 5700
    2500 2 3.194 300 0.95 200 38.328 3562.5
    2500 2 3.288 300 0.95 200 39.456 3562.5
    2500 2 3.409 300 0.95 200 40.908 3562.5
       0 1 3.194   0 1      0  0        0
];
for k = 1:size(cases,1)
    args = num2cell(cases(k,1:5));
    [w,v,t,ok] = driveline(args{:});
    assert(ok && all(abs([w v t] - cases(k,6:8)) < 1e-9))
end
% TC04 first, followed by seven range and data checks
bad = [3200 0 3.194 0 .95
       3200 3 3.194 0 .95
       NaN  1 3.194 0 .95
       -1   1 3.194 0 .95
       4000 1 0     0 .95
       4000 1 3.194 0 1.1
       4000 1 3.194 0 0
       4000 1 3.194 -1 .95];
for k = 1:size(bad,1)
    args = num2cell(bad(k,:));
    [w,v,t,ok] = driveline(args{:});
    assert(~ok && all(isnan([w v t])))
end
% TC06: same finite value as TC02, but signal quality is false.
[w,v,t,ok] = driveline(4000,1,3.194,300,.95,false);
assert(~ok && all(isnan([w v t])))
disp('14 driveline checks passed')
end
