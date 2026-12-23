function speedKmh = decode_vehicle_speed(dataBytes)
%DECODE_VEHICLE_SPEED 解码虚构0x321教学帧中的小端车速。
%   dataBytes可以是一行或多行字节，每行至少包含Byte0和Byte1。
%   speedKmh = (Byte0 + 256*Byte1) * 0.01。

    validateattributes(dataBytes, {'numeric'}, ...
        {'2d', 'nonempty', 'integer', '>=', 0, '<=', 255}, ...
        mfilename, 'dataBytes');

    if size(dataBytes, 2) < 2
        error("TboxDemo:FrameTooShort", "每行至少需要Byte0和Byte1。")
    end

    raw = double(dataBytes(:, 1)) + 256 * double(dataBytes(:, 2));
    speedKmh = raw * 0.01;
end

