classdef Button < BaseComponent
    properties
        label;
        parent;
    end

    methods
        function self = Button(parent, label, x, y, width, height, toggle)

            style = "pushbutton";
            if nargin < 7
                toggle = false;
            end

            if toggle
                style = "togglebutton"; 
            end

            self.label = label;
            self.parent = parent;
            self.component = uicontrol(parent, "Style", style, "String", label, "Units", "pixels", "Position", [x y width height], "FontWeight", "bold", "FontSize", 11);
        end

        function setColor(self, color)
            self.set("ForegroundColor", color);
        end
    end
end