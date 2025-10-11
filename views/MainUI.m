classdef MainUI

    properties
        title;
        width;
        height;
        parent;
        leftside;
        header;
        rightSide;
        nav;
    end

    methods
        function self = MainUI(title, width, height)
            self.title = title;
            self.width = width;
            self.height = height;
        end
        function render(self)
            self.createLayout();
            % self.setupHeaderPanel();
        end

        function createLayout(self)
            ScreenWidth = get(0,'screensize')(3);
            ScreenHeight = get(0,'screensize')(4);
            xPos = (ScreenWidth - self.width) / 2;
            yPos = (ScreenHeight - self.height) / 2;
            self.parent = figure("Name", self.title, "NumberTitle", "off", "Menubar", "None", "Position", [xPos yPos self.width self.height]);
            position = self.getParentPosition();
            width = position(3);
            
            % Header
            self.header = Header(self.parent, 0, self.height - 80, self.width, 80);
            
            % Nav
            self.nav = Nav(self.parent, 0, 0, 0, 80);
            self.nav.setBGColor([1 1 1]);
            self.nav.setXY((self.width - self.nav.getWidth()) / 2, 20);


            % Left title
            leftTitle = Text(self.parent, "Historique de changement", 0, self.header.getY() - 40, 0.2 * self.width, 40);
            leftTitle.setTextAlign("right");

            % Right title
            rightTitle = Text(self.parent, "Filtrer", 0.8 * self.width, self.header.getY() - 40, 0.2 * self.width, 40);

            % changeHistoric Container
            changeHistoricContainer = Container(self.parent, 0, 0, 0.2 * self.width, leftTitle.getY());
            changeHistoricContainer.setBGColor([0.2 0.2 0.2]);
            changeHistoricContainer.refresh();

            % Create Filter Container
            self.createImageProcessorContainer(0.8 * self.width, leftTitle.getY() - leftTitle.getHeight(), 0.2 * self.width);
            
        end

        function position = getParentPosition(self)
            position = get(self.parent, "Position");
        end

        function container =  createFilterContainer(self, x, y, width)
            % Convolutionnal filter
            %% Title
            convFilterTitle = Text(self.parent, "Filtre de Convolution", x, y, width, 40);
            convFilterTitle.setTextAlign("right");
            convFilterTitle.setBGColor([0.7 0.7 0.7]);
                
            container = Container(self.parent, self.width - width, convFilterTitle.getY() - 80, width, 80);
            container.setDirection("row");
            container.setBGColor([0.2 0.2 0.2]);
            container.setItemsAlignment("space-around");
            %% Options
            borderDetectionBtn = Button(container.component, "Detection de bordure", 0, 0, 200, 40);
            smoothFilterBtn = Button(container.component, "Lisser", 0, 0, 100, 40);
            customConvFilter = Button(container.component, "Noyau personnalisé", 0, 0, 140, 40);

            container.append(borderDetectionBtn);
            container.append(smoothFilterBtn);
            container.append(customConvFilter);
        
            container.render();
        end

        function createImageProcessorContainer(self, x, y, width)

            % Linear Transformation
            %% Title
            linearTransformationTitle = Text(self.parent, "Transformation Linéaire", x, y, width, 40);
            linearTransformationTitle.setTextAlign("right");
            linearTransformationTitle.setBGColor([0.7 0.7 0.7]);
                
            linearTransformationContainer = Container(self.parent, self.width - width, linearTransformationTitle.getY() - 200, width, 200);
            linearTransformationContainer.setDirection("column");
            linearTransformationContainer.setBGColor([0.2 0.2 0.2]);
            linearTransformationContainer.setItemsAlignment("space-around");

            %% Options
            negative = Button(linearTransformationContainer.component, "Négative", 0, 0, 0.9 * width, 40);
            contrast = Button(linearTransformationContainer.component, "Contrast", 0, 0, 0.9 * width, 40);
            intensity = Button(linearTransformationContainer.component, "Intensité", 0, 0, 0.9 * width, 40);

            linearTransformationContainer.append(negative);
            linearTransformationContainer.append(contrast);
            linearTransformationContainer.append(intensity);
        
            linearTransformationContainer.render();


            % Elementary transformation
            elementaryTransformationTitle = Text(self.parent, "Transformation Elementaire", x, linearTransformationContainer.getY() - 40, width, 40);
            elementaryTransformationTitle.setTextAlign("right");
            elementaryTransformationTitle.setBGColor([0.7 0.7 0.7]);

            elementaryTransformationContainer = Container(self.parent, self.width - width, elementaryTransformationTitle.getY() - 250, width, 250);
            elementaryTransformationContainer.setDirection("column");
            elementaryTransformationContainer.setBGColor([0.2 0.2 0.2])
            elementaryTransformationContainer.setItemsAlignment("space-around");

            %% Options
            reflexionBtn = Button(elementaryTransformationContainer.component, "Reflexion", 0, 0, 0.9 * width, 40);
            rotationBtn = Button(elementaryTransformationContainer.component, "Rotation", 0, 0, 0.9 * width, 40);
            cutBtn = Button(elementaryTransformationContainer.component, "Couper", 0, 0, 0.9 * width, 40);
            resizeBtn = Button(elementaryTransformationContainer.component, "Redimensionner", 0, 0, 0.9 * width, 40);

            elementaryTransformationContainer.append(reflexionBtn);
            elementaryTransformationContainer.append(rotationBtn);
            elementaryTransformationContainer.append(cutBtn);
            elementaryTransformationContainer.append(resizeBtn);

            elementaryTransformationContainer.render();

        end

 
    end

end