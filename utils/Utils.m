classdef Utils < handle

    methods ( Static )
        function maxValue = getMax(a, b)
            maxValue = ifelse(a >= b, a, b);
        end

        function absoluteValue = abs(value)
            absoluteValue = ifelse( value < 0, -value, value);
        end
    end

end