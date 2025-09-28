classdef Utils < handle

    methods ( Static )
        function maxValue = getMax(a, b)
            maxValue = ifelse(a >= b, a, b);
        end
    end

end