function controlEnable = vcu_enable_reference(faultFlag, enableRequest)
%VCU_ENABLE_REFERENCE Minimal independent teaching reference logic.
% controlEnable = enableRequest AND NOT faultFlag
%
% Inputs must contain only 0/1 values and have the same size.
% This is a combinational teaching example, not a production VCU strategy.

    if ~isequal(size(faultFlag), size(enableRequest))
        error('faultFlag and enableRequest must have the same size.');
    end

    faultValues = double(faultFlag(:));
    enableValues = double(enableRequest(:));

    if any(~ismember(faultValues, [0 1])) || any(~ismember(enableValues, [0 1]))
        error('Inputs must contain only 0 or 1.');
    end

    controlEnable = double((enableRequest == 1) & (faultFlag == 0));
end
