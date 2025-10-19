classdef MainUI < handle

    properties
        title;
        width;
        height;
        parent;
        leftside;
        header;
        rightSide;
        nav;
        imageService = ImageService();
        imageContainer;
        imageAx;
    end

    methods
        function self = MainUI(title, width, height)
            self.title = title;
            self.width = width;
            self.height = height;
        end

        function self = setImageService(self, imageService)
            self.imageService = imageService;
        end

        function imgS = getImageService(self)
            imgS = self.imageService;
        end

        function self = render(self)
            self.createLayout();
            self.setupEventsListener();
        end

        function self = createLayout(self)
            printf("UI class image Service Image: %s\n", class(self.imageService.image));
        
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
            % leftTitle = Text(self.parent, "Filtrer", 0, self.header.getY() - 40, 0.2 * self.width, 40);
            % leftTitle.setTextAlign("right");

            % % Right title
            % rightTitle = Text(self.parent, "Filtrer", 0.8 * self.width, self.header.getY() - 40, 0.2 * self.width, 40);

            % changeHistoric Container
            % changeHistoricContainer = Container(self.parent, 0, 0, 0.2 * self.width, leftTitle.getY());
            % changeHistoricContainer.setBGColor([(40/255) (42/255) (58/255)]);
            % changeHistoricContainer.refresh();

            % Create Filter Container
            self.createImageProcessorContainer(0, self.header.getY() - 40, 0.2 * self.width);

            % Image container
            self.setupImageContainer();

            self.refreshImage();

        end

        function img = getImage(self)
            img = self.imageService.getImage();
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
            container.setBGColor([(40/255) (42/255) (58/255)]);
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
            linearTransformationTitle.setBGColor([(242/255) (242/255) (242/255)]);
            linearTransformationTitle.setColor([(40/255) (42/255) (58/255)]);

            linearTransformationTitle.setX(linearTransformationTitle.getX() + 20);
            linearTransformationTitle.refresh();


            linearTransformationContainer = Container(self.parent, x, linearTransformationTitle.getY() - 200, width, 200);
            linearTransformationContainer.setDirection("column");
            linearTransformationContainer.setBGColor([(40/255) (42/255) (58/255)]);
            linearTransformationContainer.setItemsAlignment("space-around");

            %% Options
            negative = Button(linearTransformationContainer.component, "Négative", 0, 0, 0.9 * width, 40);
            contrast = Button(linearTransformationContainer.component, "Contrast", 0, 0, 0.9 * width, 40);
            intensity = Button(linearTransformationContainer.component, "Intensité", 0, 0, 0.9 * width, 40);

            function sayHello(obj, event)
                msgbox("Negative button clicked!");
            end

            negative.set("Callback", @sayHello);

            linearTransformationContainer.append(negative);
            linearTransformationContainer.append(contrast);
            linearTransformationContainer.append(intensity);

            linearTransformationContainer.render();


            % Elementary transformation
            elementaryTransformationTitle = Text(self.parent, "Transformation Elementaire", x, linearTransformationContainer.getY() - 40, width, 40);
            elementaryTransformationTitle.setBGColor([(242/255) (242/255) (242/255)]);
            elementaryTransformationTitle.setColor([(40/255) (42/255) (58/255)]);
            elementaryTransformationTitle.setX(elementaryTransformationTitle.getX() + 20);
            elementaryTransformationTitle.refresh();


            elementaryTransformationContainer = Container(self.parent, x, elementaryTransformationTitle.getY() - 250, width, 250);
            elementaryTransformationContainer.setDirection("column");
            elementaryTransformationContainer.setBGColor([(40/255) (42/255) (58/255)])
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

        function self = setupEventsListener(self)
            self.setupHeaderEventsListener(); 
        end


        function self = setupHeaderEventsListener(self)
            self.header.importButton.set("Callback", @(event_, args) self.setImage());
        end

        function self = setImage(self)
            [file, path] = uigetfile(
                        {'*.png;*.jpg;*.jpeg;*.bmp;*.gif', 'Fichiers image (*.png, *.jpg, *.jpeg, *.bmp, *.gif)'}, 
                        'Sélectionnez une image');

            self.imageService.setImage(Image(strcat(path, file)));
            self.refreshImage();
        end

        function self = setupImageContainer(self)
            self.imageContainer = Container(self.parent, 0.2 * self.width + 20, 0, 0.6 * self.width, self.height - self.header.getHeight());
            self.imageContainer.setBGColor([1 1 1]);
            self.imageContainer.render();

            self.imageAx = axes('Parent', self.imageContainer.component, 'Position', [0 0 1 1]);

            self.imageContainer.render();
        end

        function self = refreshImage(self)
            imshow(self.getImage(), "Parent", self.imageAx);
        end

    end

    

end
