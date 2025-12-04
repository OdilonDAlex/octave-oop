classdef Slider < BaseComponent
    properties
        parent;
    end

    methods
        function self = Slider(parent, x, y, width, height, min_, max_, value)
            self.parent = parent;
            self.component = uicontrol(parent, "Style", "slider", "Units", "pixels", "Position", [x y width height], "min", min_, "max", max_, "value", value, "BackgroundColor", [0.93 0.94 0.96]);
        end
    end
end