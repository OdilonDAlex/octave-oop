classdef Select < BaseComponent
    properties
        values;
        value;
        component;
    end

    methods
        function self = Select(parent, x, y, width, height, values)

            self.component = uicontrol(parent, "Style", "popupmenu", "Units", "pixels", "Position", [x y width height], "String", values, "Value", 0);

            self.values = values;

        end 
    end
end