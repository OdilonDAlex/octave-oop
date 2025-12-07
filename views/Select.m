classdef Select < BaseComponent
    properties
        values;
        value;
        component;
    end

    methods
        function self = Select(parent, x, y, width, height, values)

            self.component = uicontrol(parent, "Style", "popupmenu", "Units", "pixels", "Position", [x y width height], "String", values, "Value", 1, "BackgroundColor", Theme.ColorBgLighter, "ForegroundColor", Theme.ColorTextDark, "FontSize", Theme.FontSizeNormal);
            % Note: ForegroundColor might not work on all OS/Octave versions for popupmenu, and text might remain black. 
            % If text is black, a light background is safer. 
            % However, let's try to stick to the theme. If it looks bad (black text on dark bg), we might need to revert to light bg for select.
            % Given the user wants "Dark UI", I'll try dark. But standard dropdowns are tricky.
            % Actually, let's use a slightly lighter background for the dropdown to ensure readability if text color can't be changed easily.
            % But wait, Theme.ColorTextDark is [0.1 0.1 0.1]. 
            % If I use Theme.ColorBgLighter (dark grey), I should use Theme.ColorTextMain (white).
            
            set(self.component, "ForegroundColor", Theme.ColorTextMain);
            set(self.component, "BackgroundColor", Theme.ColorBgButton);

            self.values = values;

        end 
    end
end