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
        xPos;
        yPos;
        intensityControl;
        constrastControl;
        resizeControl;
        rotateControl;
        kernelControl;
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

            ScreenWidth = get(0,'screensize')(3);
            ScreenHeight = get(0,'screensize')(4);
            self.xPos = (ScreenWidth - self.width) / 2;
            self.yPos = (ScreenHeight - self.height) / 2;
            self.parent = figure("Name", self.title, "NumberTitle", "off", "Menubar", "None", "Position", [self.xPos self.yPos self.width self.height]);

            set(gcf, "Resize", "off");
            
            position = self.getParentPosition();
            width = position(3);

            % Header
            self.header = Header(self.parent, 0, self.height - 80, self.width, 80);

            % Reset image
            resetImageBtn = Button(self.parent, "Restaurer", 10, self.height - 60, 120, 40);
            resetImageBtn.setColor([0.98 0.98 0.99]);
            resetImageBtn.setBGColor([0.20 0.70 0.55]);
            resetImageBtn.set("Callback", @(event_, args) self.resetImage())

            % Nav
            self.nav = Nav(self.parent, 0, 0, 0, 80);
            self.nav.setBGColor([1 1 1]);
            self.nav.setXY((self.width - self.nav.getWidth()) / 2, 20);

            % Create Image Filter Container
            [convFilterTitle, filterContainer, channelIsolationTitle, channelIsolationContainer] = self.createImageFilterContainer(0, self.header.getY() - 40, 0.2 * self.width);

            % Create Image process Contrainer
            [linearTransformationTitle, linearTransformationContainer, elementaryTransformationTitle, elementaryTransformationContainer] = self.createImageProcessorContainer(0, self.header.getY() - 40, 0.2 * self.width);


            % Image container
            self.setupImageContainer();


            % Image IntensityControl
            self.intensityControl = self.createIntensityControl(self.width - 0.18 * self.width, 0, 0.18 * self.width, self.height - self.header.getHeight(), "Intensité");


            % Image ConstrastControl
            self.constrastControl = self.createContrastControl(self.width - 0.18 * self.width, 0, 0.18 * self.width, self.height - self.header.getHeight(), "Contraste");

            % Image ResizeControl
            self.resizeControl =  self.createResizeControl(self.width - 0.18 * self.width, 0, 0.18 * self.width, self.height - self.header.getHeight(), "Valeur");


            % Image Rotation
            self.rotateControl = self.createRotateControl(self.width - 0.18 * self.width, 0, 0.18 * self.width, self.height - self.header.getHeight(), "Valeur ( en ° )");


            % Custom border detection kernel
            self.kernelControl = self.createCustomKernelControl(self.width - 0.18 * self.width, 0, 0.18 * self.width, self.height - self.header.getHeight(), "Noyau");

            % Hide controls by defaults
            self.hideControls();
            
            
            if self.imageService && self.getImage()
                self.refreshImage();
            end

            % Nav
            self.nav = Nav(self.parent, 0, 0, 0, 50);
            self.nav.setBGColor([1 1 1]);
            self.nav.setXY((self.width - self.nav.getWidth()) / 2, 5);

            self.nav.filterButton.set("Value", 1);

            function toggleImageProcessorContainerVisibility(visible)
                self.hideControls();
                linearTransformationTitle.toggleVisibility(visible);
                linearTransformationContainer.toggleVisibility(visible);
                elementaryTransformationTitle.toggleVisibility(visible);
                elementaryTransformationContainer.toggleVisibility(visible);
            end

            function toggleImageFilterContainerVisibility(visible)
                self.hideControls();
                convFilterTitle.toggleVisibility(visible);
                filterContainer.toggleVisibility(visible);
                channelIsolationTitle.toggleVisibility(visible);
                channelIsolationContainer.toggleVisibility(visible);
            end

            toggleImageFilterContainerVisibility(false);
            toggleImageProcessorContainerVisibility(false);

            function showImageFilterContainer()
                self.nav.filterButton.set("Value", 1);
                self.nav.processButton.set("Value", 0);
                toggleImageFilterContainerVisibility(true);
                toggleImageProcessorContainerVisibility(false);
            end

            function showImageProcessorContainer()
                self.nav.filterButton.set("Value", 0);
                self.nav.processButton.set("Value", 1);
                toggleImageFilterContainerVisibility(false);
                toggleImageProcessorContainerVisibility(true);
            end

            showImageFilterContainer();

            self.nav.filterButton.set("Callback", @(event, args) showImageFilterContainer());
            self.nav.processButton.set("Callback", @(event, args) showImageProcessorContainer());

        end

        function resetImage(self)
            self.imageService = self.imageService.resetImage();
            imshow(self.getImage(), "Parent", self.imageAx);
        end

        function img = getImage(self)
            img = self.imageService.getImage();
        end

        function position = getParentPosition(self)
            position = get(self.parent, "Position");
        end

        function [convFilterTitle, filterContainer, channelIsolationTitle, channelIsolationContainer] =  createImageFilterContainer(self, x, y, width)
            % Convolutionnal filter
            %% Title
            convFilterTitle = Text(self.parent, "Filtre de Convolution", x, y, width, 40);
            convFilterTitle.setBGColor([0.93 0.94 0.96]);
            convFilterTitle.setColor([0.15 0.16 0.20]);

            convFilterTitle.setX(convFilterTitle.getX() + 20);
            convFilterTitle.refresh();


            filterContainer = Container(self.parent, x, convFilterTitle.getY() - 200, width, 200);
            filterContainer.setDirection("column");
            filterContainer.setBGColor([0.18 0.24 0.35]);
            filterContainer.setItemsAlignment("space-around");

            %% Options
            borderDetectionBtn = Button(filterContainer.component, "Detection de bordure", 0, 0, 0.85 * width, 40);
            smoothFilterBtn = Button(filterContainer.component, "Lisser", 0, 0, 0.85 * width, 40);
            customConvFilter = Button(filterContainer.component, "Noyau personnalisé", 0, 0, 0.85 * width, 40);

            filterContainer.append(customConvFilter);
            filterContainer.append(smoothFilterBtn);
            filterContainer.append(borderDetectionBtn);

            filterContainer.render();

            %% Events Listener
            smoothFilterBtn.set("Callback", @(event_, args) self.refreshImage(self.imageService.filter(SmoothFilter.getInstance())));

            borderDetectionBtn.set("Callback", @(event_, args) self.refreshImage(self.imageService.filter(ConvolutionnalBorderDetectionFilter.getInstance())));

            customConvFilter.set("Callback", @(event_, args) self.toggleCustomKernelVisibility(true));

            % Channel Isolation
            channelIsolationTitle = Text(self.parent, "Isolation de Cannaux", x, filterContainer.getY() - 40, width, 40);
            channelIsolationTitle.setBGColor([0.93 0.94 0.96]);
            channelIsolationTitle.setColor([0.15 0.16 0.20]);
            channelIsolationTitle.setX(channelIsolationTitle.getX() + 20);
            channelIsolationTitle.refresh();

            channelIsolationContainer = Container(self.parent, x, channelIsolationTitle.getY() - 200, width, 200);
            channelIsolationContainer.setDirection("column");
            channelIsolationContainer.setBGColor([0.18 0.24 0.35]);
            channelIsolationContainer.setItemsAlignment("space-around");

            %% Options
            redChannelBtn = Button(channelIsolationContainer.component, "Canal Rouge", 0, 0, 0.85 * width, 40);
            greenChannelBtn = Button(channelIsolationContainer.component, "Canal Vert", 0, 0, 0.85 * width, 40);
            blueChannelBtn = Button(channelIsolationContainer.component, "Canal Bleu", 0, 0, 0.85 * width, 40);

            channelIsolationContainer.append(redChannelBtn);
            channelIsolationContainer.append(greenChannelBtn);
            channelIsolationContainer.append(blueChannelBtn);

            % Event Listener
            redChannelBtn.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(RedChannelFilter.getInstance())));
            greenChannelBtn.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(GreenChannelFilter.getInstance())));
            blueChannelBtn.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(BlueChannelFilter.getInstance())));

            channelIsolationContainer.render();
        end

        function container = createIntensityControl(self, x, y, width, height, title)

            container = Container(self.parent, x, y, width, height, "column", 20, "center");
            container.setBGColor([0.96 0.97 0.98]);


            %% slider
            slider = Slider(container.component, 0, 0, 0.9 * width, 40, -100, 100, 0);


            % Process
            slider.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(IntensityTransformation.getInstance(), (get(slider, "value") / 100) * 255, true)));

            %% Title
            title = Text(container.component, title, 0, 0, 0.9 * width, 40);
            title.setBGColor([0.93 0.94 0.96]);
            title.setColor([0.15 0.16 0.20]);

            container.append(slider);
            container.append(title);

            container.render();
        end

        function container = createContrastControl(self, x, y, width, height, title)

            container = Container(self.parent, x, y, width, height, "column", 20, "center");
            container.setBGColor([0.96 0.97 0.98]);


            %% slider
            slider = Slider(container.component, 0, 0, 0.9 * width, 40, 0, 2, 1);


            % Process
            slider.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(ConstrastTransformation.getInstance(), get(slider, "value"), true)));

            %% Title
            title = Text(container.component, title, 0, 0, 0.9 * width, 40);
            title.setBGColor([0.93 0.94 0.96]);
            title.setColor([0.15 0.16 0.20]);

            container.append(slider);
            container.append(title);

            container.render();
        end

        function container = createResizeControl(self, x, y, width, height, title)

            container = Container(self.parent, x, y, width, height, "column", 20, "center");
            container.setBGColor([0.96 0.97 0.98]);


            %% slider
            slider = Slider(container.component, 0, 0, 0.9 * width, 40, 0, 1, 1);


            % Process
            slider.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(Resize.getInstance(), get(slider, "value"), true)));

            %% Title
            title = Text(container.component, title, 0, 0, 0.9 * width, 40);
            title.setBGColor([0.93 0.94 0.96]);
            title.setColor([0.15 0.16 0.20]);

            container.append(slider);
            container.append(title);

            container.render();
        end

        function container = createCustomKernelControl(self, x, y, width, height, title)

            container = Container(self.parent, x, y, width, height, "column", 20, "center");
            container.setBGColor([0.96 0.97 0.98]);


            %% slider
            select = Select(container.component, 0, 0, 0.9 * width, 40, {
                "laplacian", "prewitt", "sobel"
            });


            % Process
            select.set("Callback", @(event_, args) self.refreshImage(self.imageService.filter(ConvolutionnalBorderDetectionFilter.getInstance(), get(select, "value"), true)));

            %% Title
            title = Text(container.component, title, 0, 0, 0.9 * width, 40);
            title.setBGColor([0.93 0.94 0.96]);
            title.setColor([0.15 0.16 0.20]);

            container.append(select);
            container.append(title);

            container.render();
        end

        function container = createRotateControl(self, x, y, width, height, title)

            container = Container(self.parent, x, y, width, height, "column", 20, "center");
            container.setBGColor([0.96 0.97 0.98]);


            %% slider
            slider = Slider(container.component, 0, 0, 0.9 * width, 40, -180, 180, 0);


            % Process
            slider.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(Rotation.getInstance(), get(slider, "value"), true)));

            %% Title
            title = Text(container.component, title, 0, 0, 0.9 * width, 40);
            title.setBGColor([0.93 0.94 0.96]);
            title.setColor([0.15 0.16 0.20]);

            container.append(slider);
            container.append(title);

            container.render();
        end


        function [linearTransformationTitle, linearTransformationContainer, elementaryTransformationTitle, elementaryTransformationContainer] = createImageProcessorContainer(self, x, y, width)

            % Linear Transformation
            %% Title
            linearTransformationTitle = Text(self.parent, "Transformation Linéaire", x, y, width, 40);
            linearTransformationTitle.setBGColor([0.93 0.94 0.96]);
            linearTransformationTitle.setColor([0.15 0.16 0.20]);

            linearTransformationTitle.setX(linearTransformationTitle.getX() + 20);
            linearTransformationTitle.refresh();


            linearTransformationContainer = Container(self.parent, x, linearTransformationTitle.getY() - 200, width, 200);
            linearTransformationContainer.setDirection("column");
            linearTransformationContainer.setBGColor([0.18 0.24 0.35]);
            linearTransformationContainer.setItemsAlignment("space-around");

            %% Options
            negative = Button(linearTransformationContainer.component, "Négative", 0, 0, 0.85 * width, 40);
            contrast = Button(linearTransformationContainer.component, "Contrast", 0, 0, 0.85 * width, 40);
            intensity = Button(linearTransformationContainer.component, "Intensité", 0, 0, 0.85 * width, 40);


            linearTransformationContainer.append(negative);
            linearTransformationContainer.append(contrast);
            linearTransformationContainer.append(intensity);

            linearTransformationContainer.render();

            %% Events Listener
            negative.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(NegativeTrasnformation.getInstance())));
            intensity.set("Callback", @(event_, args) self.toggleIntensityControlVisibility(true));
            contrast.set("Callback", @(event_, args) self.toggleContrastControlVisibility(true));

            % Elementary transformation
            elementaryTransformationTitle = Text(self.parent, "Transformation Elementaire", x, linearTransformationContainer.getY() - 40, width, 40);
            elementaryTransformationTitle.setBGColor([0.93 0.94 0.96]);
            elementaryTransformationTitle.setColor([0.15 0.16 0.20]);
            elementaryTransformationTitle.setX(elementaryTransformationTitle.getX() + 20);
            elementaryTransformationTitle.refresh();


            elementaryTransformationContainer = Container(self.parent, x, elementaryTransformationTitle.getY() - 250, width, 250);
            elementaryTransformationContainer.setDirection("column");
            elementaryTransformationContainer.setBGColor([0.18 0.24 0.35])
            elementaryTransformationContainer.setItemsAlignment("space-around");

            %% Options
            reflexionYBtn = Button(elementaryTransformationContainer.component, "Reflexion Y", 0, 0, 0.85 * width, 40);
            reflexionXBtn = Button(elementaryTransformationContainer.component, "Reflexion X", 0, 0, 0.85 * width, 40);
            rotationBtn = Button(elementaryTransformationContainer.component, "Rotation", 0, 0, 0.85 * width, 40);
            cutBtn = Button(elementaryTransformationContainer.component, "Couper", 0, 0, 0.85 * width, 40);
            resizeBtn = Button(elementaryTransformationContainer.component, "Redimensionner", 0, 0, 0.85 * width, 40);

            elementaryTransformationContainer.append(reflexionYBtn);
            elementaryTransformationContainer.append(reflexionXBtn);
            elementaryTransformationContainer.append(rotationBtn);
            elementaryTransformationContainer.append(cutBtn);
            elementaryTransformationContainer.append(resizeBtn);

            % Event Listener
            resizeBtn.set("Callback", @(event_, args) self.toggleResizeControlVisibility(true));

            reflexionXBtn.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(ReflexionTransformation.getInstance())));

            reflexionYBtn.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(ReflexionTransformation.getInstance(), "vertical")));

            rotationBtn.set("Callback", @(event_, args) self.toggleRotateControlVisibility(true));

            cutBtn.set("Callback", @(event_, args) self.cropImage());

            elementaryTransformationContainer.render();

        end

        function self = setupEventsListener(self)
            self.setupHeaderEventsListener();
        end


        function self = setupHeaderEventsListener(self)
            self.header.importButton.set("Callback", @(event_, args) self.setImage());
            self.header.exportButton.set("Callback", @(event_, args) self.saveImage());
        end

        function saveImage(self)
            [file, path] = uiputfile({"*.png;*.jpg;*.jpeg"}, "Sauvegader en tant que...");
            imwrite(self.getImage(), fullfile(path, file));
            
        end

        function self = setImage(self)
            [file, path] = uigetfile(
                        {'*.png;*.jpg;*.jpeg;*.bmp;*.gif', 'Fichiers image (*.png, *.jpg, *.jpeg, *.bmp, *.gif)'},
                        'Sélectionnez une image');

            self.imageService = self.imageService.setImage(Image(strcat(path, file)));
            self.refreshImage();
        end

        function self = setupImageContainer(self)
            self.imageContainer = Container(self.parent, 0.2 * self.width + 20, 0, 0.6 * self.width, self.height - self.header.getHeight());
            self.imageContainer.setBGColor([0.96 0.97 0.98]);
            self.imageContainer.render();

            self.imageAx = axes('Parent', self.imageContainer.component, 'Position', [0 0 1 1]);

            self.imageContainer.render();
        end

        function cropImage(self)
            h = figure("Name", "Crop Image", "NumberTitle", "off", "menubar", "None", "Position", [self.xPos self.yPos self.width self.height]);

            tmp_axes = axes("Parent", h, "Position", [0 0 1 1]);

            imshow(self.getImage(), "Parent", tmp_axes);

            response = imcrop();

            close(h);

            new_image = Image(response);
            new_image.setPath(self.imageService.image.path);

            self.refreshImage(new_image);

        end

        function self = refreshImage(self, image)

            printf("LOG: refreshImage : Image type: "); disp(class(image));
            if nargin > 1
                self.imageService = self.imageService.setImage(image);
            end

            imshow(self.getImage(), "Parent", self.imageAx);       
        end

        function toggleIntensityControlVisibility(self, visible)
            self.hideControls();
            self.intensityControl.toggleVisibility(visible);
        end

        function toggleContrastControlVisibility(self, visible)
            self.hideControls();
            self.constrastControl.toggleVisibility(visible);
        end

        function toggleResizeControlVisibility(self, visible)
            self.hideControls();
            self.resizeControl.toggleVisibility(visible);
        end

        function toggleRotateControlVisibility(self, visible)
            self.hideControls();
            self.rotateControl.toggleVisibility(visible);
        end

        function toggleCustomKernelVisibility(self, visible)
            self.hideControls();
            self.kernelControl.toggleVisibility(visible);
        end

        function hideControls(self)
            self.intensityControl.toggleVisibility(false);
            self.constrastControl.toggleVisibility(false);
            self.resizeControl.toggleVisibility(false);
            self.rotateControl.toggleVisibility(false);
            self.kernelControl.toggleVisibility(false);
        end
    end
end
