classdef Text <  BaseComponent

    properties
        parent;
        label;
    end
    
    methods
        function self = Text(parent, label, x, y, width, height)
            self.parent = parent;
            self.component = uicontrol(parent, "Style", "text", "String", label, "Units", "pixels", "Position", [x y width height], "horizontalalignment", "left", "FontSize", Theme.FontSizeNormal);
            
            % Default color
            self.setColor(Theme.ColorTextMain);
            self.setBGColor(Theme.ColorBgDark);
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
        
        function setAsTitle(self)
            % Make text larger and bold for titles
            self.set("FontSize", Theme.FontSizeLarge);
            self.set("FontWeight", "bold");
        end
        
        function setAsSubtitle(self)
            % Slightly larger for subtitles
            self.set("FontSize", Theme.FontSizeNormal);
            self.set("FontWeight", "bold");
        end
    end

end