classdef Container <  BaseComponent
    properties
        elements = {};
        
        % row, column
        direction;
        gap;

        % start, center, space-between, space-around
        itemsAlignment; 
    end

    methods
        function self = Container(parent, x, y, width, height, direction, gap, itemsAlignment)

            self.component = uipanel("Parent", parent, "Units", "pixels", "Position", [x y width height]);

            if nargin >= 6
                self.direction = direction;
            else
                self.direction = "column";
            end

            if nargin >= 7
                self.gap = gap;
            else
                self.gap = 25; 
            end

            if nargin >= 8
                self.itemsAlignment = itemsAlignment;
            else
                self.itemsAlignment = "start";
            end

        end

        function setDirection(self, direction_)
            if ~(strcmp(self.direction, "row") | strcmp(self.direction, "column"))
                error("invalid paremeter");
            end
            self.direction = direction_;
        end

        function append(self, element)
            count = length(self.elements);
            self.elements{count + 1} = element;
        end

        function render(self)
            switch(self.itemsAlignment)
                case "start"
                    self.renderUsingStartAlignment();

                case "center"
                    self.renderUsingCenterAlignment();

                case "space-between"
                    self.renderUsingSpaceBetweenAlignment();

                case "space-around"
                    self.renderUsingSpaceAroundAlignment();
            end

            self.refresh();
        end

        function renderUsingStartAlignment(self)
            count = length(self.elements);
            height = self.getHeight();
            width = self.getWidth();
            offsetX = self.getX() + self.gap;
            offsetY = self.getY() + self.gap;

            shouldBeMinWidth = 0;
            shouldBeMinheight = 0;

            for i = (1:count)

                shouldBeMinWidth = offsetX + self.elements{i}.getWidth();
                shouldBeMinheight = offsetY + self.elements{i}.getHeight();

                switch(self.direction)
                    case "row" 
                        currentElementPosX = offsetX;
                        currentElementPosY = (height - self.elements{i}.getHeight()) / 2; 
                        offsetX += self.elements{i}.getWidth() + self.gap;
                    
                    case "column"
                        currentElementPosX = (width - self.elements{i}.getWidth()) / 2;
                        currentElementPosY = offsetY;
                        offsetY += self.elements{i}.getHeight() + self.gap;
                end

                self.elements{i}.setXY(currentElementPosX, currentElementPosY);
            end

            shouldBeMinheight += self.gap;
            shouldBeMinWidth += self.gap;

            if (shouldBeMinWidth > self.getWidth()) & strcmp(self.direction, "row")
                self.setWidth(shouldBeMinWidth);
            end

            if (shouldBeMinheight > self.getHeight()) & strcmp(self.direction, "column")
                self.setHeight(shouldBeMinheight);
            end

        end

        function renderUsingCenterAlignment(self)
        
        end

        function renderUsingSpaceBetweenAlignment(self)
        
        end

        function renderUsingSpaceAroundAlignment(self)
        
        end
    end
end