function [wheelRPM, speedKmh, axleNm, valid] = driveline(rpm, gear, circumferenceM, motorNm, eta, rpmValid)
% Forward traction only. gear is confirmed engagement (0 = neutral).
% Invalid state: all three estimates are NaN, not a measured zero.
wheelRPM = NaN;
speedKmh = NaN;
axleNm = NaN;
valid = false;
% Legacy five-argument examples assume a healthy speed signal.
if nargin == 5
    rpmValid = true;
end
if ~isscalar(rpmValid) || ~(islogical(rpmValid) || isnumeric(rpmValid)) || rpmValid ~= 1
    return
end
inputs = {rpm, gear, circumferenceM, motorNm, eta};
for k = 1:numel(inputs)
    x = inputs{k};
    if ~isnumeric(x) || ~isscalar(x) || ~isreal(x) || ~isfinite(x)
        return
    end
end
if rpm < 0 || ~ismember(double(gear), [1 2]) || circumferenceM <= 0 ...
        || motorNm < 0 || eta <= 0 || eta > 1
    return
end
ratios = [4 2.5];
total = ratios(double(gear)) * 5;
wheelRPM = double(rpm) / total;
speedKmh = wheelRPM * double(circumferenceM) * 0.06;
axleNm = double(motorNm) * total * double(eta);
valid = true;
end
