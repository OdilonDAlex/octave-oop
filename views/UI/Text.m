classdef Text <  BaseComponent

    properties
        parent;
        label;
    end
    
    methods
        function self = Text(parent, label, x, y, width, height)
            self.parent = parent;
            self.component = self.component = uicontrol(parent, "Style", "text", "String", label, "Units", "pixels", "Position", [x y width height], "horizontalalignment", "left", "FontSize", 10);
        end

        function setColor(self, color)
            self.set("ForegroundColor", color);
        end

        function setTextAlign(self, textAlignment)
            if ~(strcmp(textAlignment, "center") || strcmp(textAlignment, "left") || strcmp(textAlignment, "right"))
                error("Text Alignment must be one of the following : left, center, right");
            end

            self.set("horizontalalignment", textAlignment);

            self.refresh();
        end
    end

end