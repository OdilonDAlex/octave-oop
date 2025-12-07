classdef Divider < BaseComponent
    properties
        parent;
        orientation; % 'horizontal' or 'vertical'
    end

    methods
        function self = Divider(parent, x, y, width, height, orientation)
            self.parent = parent;
            
            if nargin < 6
                orientation = 'horizontal';
            end
            
            self.orientation = orientation;
            
            % Create a thin panel as divider
            self.component = uipanel("Parent", parent, "Units", "pixels", "Position", [x y width height], "BorderType", "none");
            
            % Set default color (light gray)
            self.setBGColor([0.85 0.85 0.85]);
        end
    end
end
