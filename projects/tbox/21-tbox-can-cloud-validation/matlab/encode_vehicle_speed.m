function frameBytes = encode_vehicle_speed(speedKmh)
%ENCODE_VEHICLE_SPEED 将虚构车速编码为0x321教学帧的8字节数据区。
%   字节序为Intel小端，精度为0.01 km/h/bit，偏移量为0。

    validateattributes(speedKmh, {'numeric'}, ...
        {'column', 'real', 'finite', '>=', 0, '<=', 655.35}, ...
        mfilename, 'speedKmh');

    raw = round(double(speedKmh) / 0.01);
    reconstructed = raw * 0.01;
    if any(abs(reconstructed - double(speedKmh)) > 1e-9)
        error("TboxDemo:UnrepresentableSpeed", ...
            "输入车速不能用0.01 km/h/bit精确表示。")
    end

    raw16 = uint16(raw);
    frameBytes = zeros(numel(raw16), 8, "uint8");
    frameBytes(:, 1) = uint8(bitand(raw16, uint16(255)));
    frameBytes(:, 2) = uint8(bitshift(raw16, -8));
end

