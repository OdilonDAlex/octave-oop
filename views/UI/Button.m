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
            self.component = uicontrol(parent, "Style", style, "String", label, "Units", "pixels", "Position", [x y width height], "FontWeight", "bold", "FontSize", Theme.FontSizeNormal);
            
            % Apply default dark theme style
            self.setBGColor(Theme.ColorBgButton);
            self.setColor(Theme.ColorTextMain);
        end

        function setColor(self, color)
            self.set("ForegroundColor", color);
        end
        
        function setStyle(self, variant)
            % Set button style variant
            % variant: 'primary', 'secondary', 'success', 'danger'
            switch(variant)
                case 'primary'
                    self.setBGColor(Theme.ColorPrimary);
                    self.setColor(Theme.ColorTextMain);
                case 'secondary'
                    self.setBGColor(Theme.ColorSecondary);
                    self.setColor(Theme.ColorTextMain);
                case 'success'
                    self.setBGColor(Theme.ColorSuccess);
                    self.setColor(Theme.ColorTextMain);
                case 'danger'
                    self.setBGColor(Theme.ColorDanger);
                    self.setColor(Theme.ColorTextMain);
            end
        end
    end
end