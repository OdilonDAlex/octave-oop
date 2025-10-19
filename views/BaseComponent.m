classdef BaseComponent < handle
    properties
        component;
    end
    
    methods
        function position = getPosition(self)
            position = get(self.component, "Position");
        end

        function x = getX(self)
            x = self.getPosition()(1);
        end

        function y = getY(self)
            y = self.getPosition()(2);
        end

        function width = getWidth(self)
            width = self.getPosition()(3);
        end

        function height = getHeight(self)
            height = self.getPosition()(4);
        end

        function value = get(self, property)
            value = get(self.component, property);
        end

        function set(self, property, value)
            set(self.component, property, value);
            self.refresh();
        end
        
        function setX(self, value)
            position = self.getPosition();
            position(1) = value;
            self.set("Position", position);
        end

        function setY(self, value)
            position = self.getPosition();
            position(2) = value;
            self.set("Position", position);
        end

        function setHeight(self, value)
            position = self.getPosition();
            position(4) = value;
            self.set("Position", position);
        end

        function setWidth(self, value)
            position = self.getPosition();
            position(3) = value;
            self.set("Position", position);
        end

        function setXY(self, x, y)
            self.setX(x);
            self.setY(y);
        end

        function setSize(self, width, height)
            self.setWidth(width);
            self.setHeight(height);
        end

        function setBGColor(self, color)
            self.set("BackgroundColor", color);
        end

        function refresh(self)
            tmpParent = self.get("Parent");;
            while ~(tmpParent == 0)
                parent = tmpParent;
                tmpParent = get(tmpParent, "Parent");
            end
            refresh(parent);
        end

        function toggleVisibility(self, visible)
            if nargin > 1
                visible = ifelse(visible, "on", "off");
            else
                visible = ifelse(strcmp(self.get("Visible"), "on"), "false", "on");
            end 

            self.set("Visible", visible);
        end

    end
end


