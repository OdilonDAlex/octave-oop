classdef Utils < handle

    methods ( Static )
        function maxValue = getMax(a, b)
            maxValue = ifelse(a >= b, a, b);
        end

        function absoluteValue = abs(value)
            absoluteValue = ifelse( value < 0, -value, value);
        end

        function buttonWidth = getButtonWidth()
            buttonWidth = 120;
        end

        function buttonHeight = getButtonHeight()
            buttonHeight = 40;
        end
        
    end

end