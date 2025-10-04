classdef Container <  BaseComponent
    properties
        elements = {};
        
        % row, column
        direction;
        gap;

        % start, center, space-between, space-around, end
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
                
                case "end"
                    self.renderUsingEndAlignment();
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

                if strcmp(self.direction, "row")
                        currentElementPosX = offsetX;
                        currentElementPosY = (height - self.elements{i}.getHeight()) / 2; 
                        offsetX += self.elements{i}.getWidth() + self.gap;
                
                else
                
                        currentElementPosX = (width - self.elements{i}.getWidth()) / 2;
                        currentElementPosY = offsetY;
                        offsetY += self.elements{i}.getHeight() + self.gap;
                end

                self.elements{i}.setXY(currentElementPosX, currentElementPosY);
            end

            shouldBeMinheight += self.gap;
            shouldBeMinWidth += self.gap;

            if (shouldBeMinWidth > self.getWidth()) && strcmp(self.direction, "row")
                self.setWidth(shouldBeMinWidth);
            end

            if (shouldBeMinheight > self.getHeight()) && strcmp(self.direction, "column")
                self.setHeight(shouldBeMinheight);
            end

        end

        function renderUsingEndAlignment(self)
            self.renderUsingStartAlignment();

            count = length(self.elements);

            lastElement = self.elements{count};

            offsetX = self.getWidth() - (lastElement.getX() + lastElement.getWidth()) - self.gap;
            offsetY = self.getHeight() - (lastElement.getY() + lastElement.getHeight()) - self.gap;

            for i = (1:count)
                if strcmp(self.direction, "row")
                    self.elements{i}.setX(self.elements{i}.getX() + offsetX);
                else
                    self.elements{i}.setY(self.elements{i}.getY() + offsetY);
                end
            end
        end

        function renderUsingCenterAlignment(self)
            self.renderUsingStartAlignment();

            firstElement = self.elements{1};
            count = length(self.elements);
            lastElement = self.elements{count};

            elementsTotalWidth = 0;
            elementsTotalHeight = 0;

            for i = (1:count)

                if strcmp(self.direction, "row")
                    elementsTotalWidth += self.elements{i}.getWidth();
                    elementsTotalHeight = Utils.getMax(elementsTotalHeight, self.elements{i}.getHeight()); 
                else
                    elementsTotalWidth = Utils.getMax(elementsTotalWidth, self.elements{i}.getWidth());
                    elementsTotalHeight += self.elements{i}.getHeight();
                end

            end

            % whitespaces
            widthWhiteSpace = self.getWidth() - elementsTotalWidth - (count - 1) * self.gap;
            heightwhiteSpace = self.getHeight() - elementsTotalHeight - (count - 1) * self.gap;

            printf("Elements total width %.2f, height %.2f\n", elementsTotalWidth, elementsTotalHeight);
            printf("widthWhiteSpace %.2f, heightwhiteSpace %.2f\n", widthWhiteSpace, heightwhiteSpace);

            marginX = widthWhiteSpace / 2;
            marginY = heightwhiteSpace / 2;

            printf("marginX %.2f, marginY %.2f\n", marginX, marginY);

            offsetX = marginX - self.elements{1}.getX();
            offsetY = marginY - self.elements{1}.getY();

            printf("offsetX %.2f, offsetY %.2f\n", offsetX, offsetY);

            % move elements to center
            for i = (1:count)
                
                if strcmp(self.direction, "row")
                    printf("moving element %d from %.2f to: %.2f \n", i, self.elements{i}.getX(), self.elements{i}.getX() + offsetX);
                    self.elements{i}.setX(self.elements{i}.getX() + offsetX);
                    printf("new position of element no. %d: %.2f \n", i, self.elements{i}.getX() + offsetX);
                else
                    printf("moving element %d from %.2f to: %.2f \n", i, self.elements{i}.getY(), self.elements{i}.getY() + offsetY);
                    self.elements{i}.setY(self.elements{i}.getY() + offsetY);
                    printf("new position of element no. %d: %f \n", i, self.elements{i}.getY() + offsetY);
                end

            end
        end

        function renderUsingSpaceBetweenAlignment(self)

            elementsTotalWidth = 0;
            elementsTotalHeight = 0;

            count = length(self.elements);
            
            for i = (1:count)
                elementsTotalWidth += self.elements{i}.getWidth();
                elementsTotalHeight += self.elements{i}.getHeight();
            end

            posX = 0;
            posY = 0;
            if strcmp(self.direction, "row")
                posX = self.getX() + self.gap;
                posY = self.getY() + (self.getHeight() - self.elements{1}.getHeight()) / 2;
            else
                posX = self.getX() + (self.getWidth() - self.elements{1}.getWidth()) / 2;
                posY = self.getY() + self.gap;
            end

            self.elements{1}.setXY(posX, posY);

            offsetX = self.elements{1}.getX() + self.elements{1}.getWidth();
            offsetY = self.elements{1}.getY() + self.elements{1}.getHeight();

            customGap = 0;

            if strcmp(self.direction, "row")
                customGap = (self.getWidth() - elementsTotalWidth - 2 * self.gap) / (count - 1);
            else
                customGap = (self.getHeight() - elementsTotalHeight - 2 * self.gap) / (count - 1);
            end
            
            for i = (2:count)
                if strcmp(self.direction, "row")
                    posX = offsetX + customGap;
                    posY = self.getY() + (self.getHeight() - self.elements{i}.getHeight()) / 2;
                else
                     posX = self.getX() + (self.getWidth() - self.elements{i}.getWidth()) / 2;
                     posY = offsetY + customGap;
                end

                self.elements{i}.setXY(posX, posY);

                offsetX += customGap + self.elements{i}.getWidth();
                offsetY += customGap + self.elements{i}.getHeight();
            end
        end

        function renderUsingSpaceAroundAlignment(self)
            elementsTotalWidth = 0;
            elementsTotalHeight = 0;

            count = length(self.elements);
            
            for i = (1:count)
                elementsTotalWidth += self.elements{i}.getWidth();
                elementsTotalHeight += self.elements{i}.getHeight();
            end

            if strcmp(self.direction, "row")
                self.gap = (self.getWidth() - elementsTotalWidth()) / (count + 1);
            else
                self.gap = (self.getHeight() - elementsTotalHeight()) / (count + 1);
            end

            self.renderUsingStartAlignment();
        end
        
        function setItemsAlignment(self, alignment)
            if (~(strcmp(alignment, "center") | strcmp(alignment, "start") | strcmp(alignment, "space-around") | strcmp(alignment, "space-between") | strcmp(alignment, "end"))) | (nargin < 2)
                error("Invalid alignment");
            end

            self.itemsAlignment = alignment;
        end
    end
end