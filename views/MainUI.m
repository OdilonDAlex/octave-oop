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
        saturationControl;
        resizeControl;
        rotateControl;
        kernelControl;
        lowPassControl;
        highPassControl;
        bandPassControl;
        imageService = ImageService();
        imageContainer;
        imageAx;
        zoomLevel = 1;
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
            self.parent = figure("Name", self.title, "NumberTitle", "off", "Menubar", "None", "Position", [self.xPos self.yPos self.width self.height], "Color", Theme.ColorBgDark);

            set(gcf, "Resize", "off");

            
            position = self.getParentPosition();
            width = position(3);

            % Header
            self.header = Header(self.parent, 0, self.height - 80, self.width, 80);

            % Reset image
            resetImageBtn = Button(self.parent, "Restaurer", 10, self.height - 60, 120, 40);
            resetImageBtn.setStyle('success');
            resetImageBtn.set("Callback", @(event_, args) self.resetImage())

            % Nav
            self.nav = Nav(self.parent, 0, 0, 0, 80);
            self.nav.setBGColor(Theme.ColorBgLighter);
            self.nav.setXY((self.width - self.nav.getWidth()) / 2, 20);

            % Create Image Filter Container
            [convFilterTitle, filterContainer, channelIsolationTitle, channelIsolationContainer] = self.createImageFilterContainer(0, self.header.getY() - 40, 0.2 * self.width);

            % Create Image process Container (Transformations only now)
            [linearTransformationTitle, linearTransformationContainer, elementaryTransformationTitle, elementaryTransformationContainer] = self.createImageProcessorContainer(0, self.header.getY() - 40, 0.2 * self.width);

            % Create Analysis Container (Fourier + Histogram)
            [fourierAnalysisTitle, fourierAnalysisContainer, histogramAnalysisTitle, histogramAnalysisContainer] = self.createAnalysisContainer(0, self.header.getY() - 40, 0.2 * self.width);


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

            % Fourier Low-Pass Filter Control
            self.lowPassControl = self.createLowPassControl(self.width - 0.18 * self.width, 0, 0.18 * self.width, self.height - self.header.getHeight(), "Rayon de Coupure (%)");

            % Fourier High-Pass Filter Control
            self.highPassControl = self.createHighPassControl(self.width - 0.18 * self.width, 0, 0.18 * self.width, self.height - self.header.getHeight(), "Rayon de Coupure (%)");

            % Fourier Band-Pass Filter Control
            self.bandPassControl = self.createBandPassControl(self.width - 0.18 * self.width, 0, 0.18 * self.width, self.height - self.header.getHeight());
            
            % Saturation Control
            self.saturationControl = self.createSaturationControl(self.width - 0.18 * self.width, 0, 0.18 * self.width, self.height - self.header.getHeight(), "Saturation");

            % Hide controls by defaults
            self.hideControls();
            
            
            if self.imageService && self.getImage()
                self.refreshImage();
            end

            % Nav
            self.nav = Nav(self.parent, 0, 0, 0, 50);
            self.nav.setBGColor(Theme.ColorBgLighter);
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

            function toggleAnalysisContainerVisibility(visible)
                self.hideControls();
                fourierAnalysisTitle.toggleVisibility(visible);
                fourierAnalysisContainer.toggleVisibility(visible);
                histogramAnalysisTitle.toggleVisibility(visible);
                histogramAnalysisContainer.toggleVisibility(visible);
            end

            toggleImageFilterContainerVisibility(false);
            toggleImageProcessorContainerVisibility(false);
            toggleAnalysisContainerVisibility(false);

            function showImageFilterContainer()
                self.nav.filterButton.set("Value", 1);
                self.nav.processButton.set("Value", 0);
                self.nav.analysisButton.set("Value", 0);
                toggleImageFilterContainerVisibility(true);
                toggleImageProcessorContainerVisibility(false);
                toggleAnalysisContainerVisibility(false);
            end

            function showImageProcessorContainer()
                self.nav.filterButton.set("Value", 0);
                self.nav.processButton.set("Value", 1);
                self.nav.analysisButton.set("Value", 0);
                toggleImageFilterContainerVisibility(false);
                toggleImageProcessorContainerVisibility(true);
                toggleAnalysisContainerVisibility(false);
            end

            function showAnalysisContainer()
                self.nav.filterButton.set("Value", 0);
                self.nav.processButton.set("Value", 0);
                self.nav.analysisButton.set("Value", 1);
                toggleImageFilterContainerVisibility(false);
                toggleImageProcessorContainerVisibility(false);
                toggleAnalysisContainerVisibility(true);
            end

            showImageFilterContainer();

            self.nav.filterButton.set("Callback", @(event, args) showImageFilterContainer());
            self.nav.processButton.set("Callback", @(event, args) showImageProcessorContainer());
            self.nav.analysisButton.set("Callback", @(event, args) showAnalysisContainer());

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
            convFilterTitle.setBGColor(Theme.ColorBgDark);
            convFilterTitle.setColor(Theme.ColorTextMain);
            convFilterTitle.setAsSubtitle();

            convFilterTitle.setX(convFilterTitle.getX() + 20);
            convFilterTitle.refresh();


            filterContainer = Container(self.parent, x, convFilterTitle.getY() - 240, width, 240);
            filterContainer.setDirection("column");
            filterContainer.setBGColor(Theme.ColorBgDark);
            filterContainer.setItemsAlignment("space-around");

            %% Options
            borderDetectionBtn = Button(filterContainer.component, "Detection de bordure", 0, 0, 0.85 * width, 35);
            smoothFilterBtn = Button(filterContainer.component, "Lisser", 0, 0, 0.85 * width, 35);
            customConvFilter = Button(filterContainer.component, "Noyau personnalisé", 0, 0, 0.85 * width, 35);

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
            channelIsolationTitle.setBGColor(Theme.ColorBgDark);
            channelIsolationTitle.setColor(Theme.ColorTextMain);
            channelIsolationTitle.setAsSubtitle();
            channelIsolationTitle.setX(channelIsolationTitle.getX() + 20);
            channelIsolationTitle.refresh();

            channelIsolationContainer = Container(self.parent, x, channelIsolationTitle.getY() - 240, width, 240);
            channelIsolationContainer.setDirection("column");
            channelIsolationContainer.setBGColor(Theme.ColorBgDark);
            channelIsolationContainer.setItemsAlignment("space-around");

            %% Options
            redChannelBtn = Button(channelIsolationContainer.component, "Canal Rouge", 0, 0, 0.85 * width, 35);
            greenChannelBtn = Button(channelIsolationContainer.component, "Canal Vert", 0, 0, 0.85 * width, 35);
            blueChannelBtn = Button(channelIsolationContainer.component, "Canal Bleu", 0, 0, 0.85 * width, 35);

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
            container.setBGColor(Theme.ColorBgDark);


            %% slider
            slider = Slider(container.component, 0, 0, 0.9 * width, 40, -100, 100, 0);


            % Process
            slider.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(IntensityTransformation.getInstance(), (get(slider, "value") / 100) * 255, true)));

            %% Title
            title = Text(container.component, title, 0, 0, 0.9 * width, 40);
            title.setBGColor(Theme.ColorBgDark);
            title.setColor(Theme.ColorTextMain);

            container.append(slider);
            container.append(title);

            container.render();
        end

        function container = createContrastControl(self, x, y, width, height, title)

            container = Container(self.parent, x, y, width, height, "column", 20, "center");
            container.setBGColor(Theme.ColorBgDark);


            %% slider
            slider = Slider(container.component, 0, 0, 0.9 * width, 40, 0, 2, 1);


            % Process
            slider.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(ConstrastTransformation.getInstance(), get(slider, "value"), true)));

            %% Title
            title = Text(container.component, title, 0, 0, 0.9 * width, 40);
            title.setBGColor(Theme.ColorBgDark);
            title.setColor(Theme.ColorTextMain);

            container.append(slider);
            container.append(title);

            container.render();
        end

        function container = createResizeControl(self, x, y, width, height, title)

            container = Container(self.parent, x, y, width, height, "column", 20, "center");
            container.setBGColor(Theme.ColorBgDark);


            %% slider
            slider = Slider(container.component, 0, 0, 0.9 * width, 40, 0, 1, 1);


            % Process
            slider.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(Resize.getInstance(), get(slider, "value"), true)));

            %% Title
            title = Text(container.component, title, 0, 0, 0.9 * width, 40);
            title.setBGColor(Theme.ColorBgDark);
            title.setColor(Theme.ColorTextMain);

            container.append(slider);
            container.append(title);

            container.render();
        end

        function container = createCustomKernelControl(self, x, y, width, height, title)

            container = Container(self.parent, x, y, width, height, "column", 20, "center");
            container.setBGColor(Theme.ColorBgDark);


            %% slider
            select = Select(container.component, 0, 0, 0.9 * width, 40, {
                "laplacian", "prewitt", "sobel"
            });


            % Process
            select.set("Callback", @(event_, args) self.refreshImage(self.imageService.filter(ConvolutionnalBorderDetectionFilter.getInstance(), get(select, "value"), true)));

            %% Title
            title = Text(container.component, title, 0, 0, 0.9 * width, 40);
            title.setBGColor(Theme.ColorBgDark);
            title.setColor(Theme.ColorTextMain);

            container.append(select);
            container.append(title);

            container.render();
        end

        function container = createRotateControl(self, x, y, width, height, title)

            container = Container(self.parent, x, y, width, height, "column", 20, "center");
            container.setBGColor(Theme.ColorBgDark);


            %% slider
            slider = Slider(container.component, 0, 0, 0.9 * width, 40, -180, 180, 0);


            % Process
            slider.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(Rotation.getInstance(), get(slider, "value"), true)));

            %% Title
            title = Text(container.component, title, 0, 0, 0.9 * width, 40);
            title.setBGColor(Theme.ColorBgDark);
            title.setColor(Theme.ColorTextMain);

            container.append(slider);
            container.append(title);

            container.render();
        end
        
        function container = createSaturationControl(self, x, y, width, height, title)

            container = Container(self.parent, x, y, width, height, "column", 20, "center");
            container.setBGColor(Theme.ColorBgDark);


            %% slider (0 to 2, with 1 being original)
            slider = Slider(container.component, 0, 0, 0.9 * width, 40, 0, 2, 1);


            % Process
            slider.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(SaturationTransformation.getInstance(), get(slider, "value"), true)));

            %% Title
            title = Text(container.component, title, 0, 0, 0.9 * width, 40);
            title.setBGColor(Theme.ColorBgDark);
            title.setColor(Theme.ColorTextMain);

            container.append(slider);
            container.append(title);

            container.render();
        end




        function [linearTransformationTitle, linearTransformationContainer, elementaryTransformationTitle, elementaryTransformationContainer] = createImageProcessorContainer(self, x, y, width)

            % Linear Transformation
            %% Title
            linearTransformationTitle = Text(self.parent, "Transformation Linéaire", x, y, width, 40);
            linearTransformationTitle.setBGColor(Theme.ColorBgDark);
            linearTransformationTitle.setColor(Theme.ColorTextMain);
            linearTransformationTitle.setAsSubtitle();

            linearTransformationTitle.setX(linearTransformationTitle.getX() + 20);
            linearTransformationTitle.refresh();


            linearTransformationContainer = Container(self.parent, x, linearTransformationTitle.getY() - 240, width, 240);
            linearTransformationContainer.setDirection("column");
            linearTransformationContainer.setBGColor(Theme.ColorBgDark);
            linearTransformationContainer.setItemsAlignment("space-around");

            %% Options
            negative = Button(linearTransformationContainer.component, "Négative", 0, 0, 0.85 * width, 35);
            contrast = Button(linearTransformationContainer.component, "Contrast", 0, 0, 0.85 * width, 35);
            intensity = Button(linearTransformationContainer.component, "Intensité", 0, 0, 0.85 * width, 35);
            saturation = Button(linearTransformationContainer.component, "Saturation", 0, 0, 0.85 * width, 35);


            linearTransformationContainer.append(negative);
            linearTransformationContainer.append(contrast);
            linearTransformationContainer.append(intensity);
            linearTransformationContainer.append(saturation);

            linearTransformationContainer.render();

            %% Events Listener
            negative.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(NegativeTrasnformation.getInstance())));
            intensity.set("Callback", @(event_, args) self.toggleIntensityControlVisibility(true));
            contrast.set("Callback", @(event_, args) self.toggleContrastControlVisibility(true));
            saturation.set("Callback", @(event_, args) self.toggleSaturationControlVisibility(true));


            % Elementary transformation
            elementaryTransformationTitle = Text(self.parent, "Transformation Elementaire", x, linearTransformationContainer.getY() - 40, width, 40);
            elementaryTransformationTitle.setBGColor(Theme.ColorBgDark);
            elementaryTransformationTitle.setColor(Theme.ColorTextMain);
            elementaryTransformationTitle.setAsSubtitle();
            elementaryTransformationTitle.setX(elementaryTransformationTitle.getX() + 20);
            elementaryTransformationTitle.refresh();


            elementaryTransformationContainer = Container(self.parent, x, elementaryTransformationTitle.getY() - 300, width, 300);
            elementaryTransformationContainer.setDirection("column");
            elementaryTransformationContainer.setBGColor(Theme.ColorBgDark)
            elementaryTransformationContainer.setItemsAlignment("space-around");

            %% Options
            reflexionYBtn = Button(elementaryTransformationContainer.component, "Reflexion Y", 0, 0, 0.85 * width, 35);
            reflexionXBtn = Button(elementaryTransformationContainer.component, "Reflexion X", 0, 0, 0.85 * width, 35);
            rotationBtn = Button(elementaryTransformationContainer.component, "Rotation", 0, 0, 0.85 * width, 35);
            cutBtn = Button(elementaryTransformationContainer.component, "Couper", 0, 0, 0.85 * width, 35);
            resizeBtn = Button(elementaryTransformationContainer.component, "Redimensionner", 0, 0, 0.85 * width, 35);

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

        function [fourierAnalysisTitle, fourierAnalysisContainer, histogramAnalysisTitle, histogramAnalysisContainer] = createAnalysisContainer(self, x, y, width)

            % Fourier Analysis
            fourierAnalysisTitle = Text(self.parent, "Analyse Fréquentielle", x, y, width, 40);
            fourierAnalysisTitle.setBGColor(Theme.ColorBgDark);
            fourierAnalysisTitle.setColor(Theme.ColorTextMain);
            fourierAnalysisTitle.setAsSubtitle();
            fourierAnalysisTitle.setX(fourierAnalysisTitle.getX() + 20);
            fourierAnalysisTitle.refresh();

            fourierAnalysisContainer = Container(self.parent, x, fourierAnalysisTitle.getY() - 320, width, 320);
            fourierAnalysisContainer.setDirection("column");
            fourierAnalysisContainer.setBGColor(Theme.ColorBgDark);
            fourierAnalysisContainer.setItemsAlignment("space-around");

            %% Options
            magnitudeSpectrumBtn = Button(fourierAnalysisContainer.component, "Spectre Magnitude FFT", 0, 0, 0.85 * width, 35);
            phaseSpectrumBtn = Button(fourierAnalysisContainer.component, "Spectre Phase FFT", 0, 0, 0.85 * width, 35);
            lowPassBtn = Button(fourierAnalysisContainer.component, "Filtre Passe-Bas", 0, 0, 0.85 * width, 35);
            highPassBtn = Button(fourierAnalysisContainer.component, "Filtre Passe-Haut", 0, 0, 0.85 * width, 35);
            bandPassBtn = Button(fourierAnalysisContainer.component, "Filtre Passe-Bande", 0, 0, 0.85 * width, 35);

            fourierAnalysisContainer.append(magnitudeSpectrumBtn);
            fourierAnalysisContainer.append(phaseSpectrumBtn);
            fourierAnalysisContainer.append(lowPassBtn);
            fourierAnalysisContainer.append(highPassBtn);
            fourierAnalysisContainer.append(bandPassBtn);

            % Event Listener
            magnitudeSpectrumBtn.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(FourierMagnitudeSpectrum.getInstance())));
            phaseSpectrumBtn.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(FourierPhaseSpectrum.getInstance())));
            lowPassBtn.set("Callback", @(event_, args) self.toggleLowPassControlVisibility(true));
            highPassBtn.set("Callback", @(event_, args) self.toggleHighPassControlVisibility(true));
            bandPassBtn.set("Callback", @(event_, args) self.toggleBandPassControlVisibility(true));

            fourierAnalysisContainer.render();

            % Histogram Analysis
            histogramAnalysisTitle = Text(self.parent, "Analyse d'Histogramme", x, fourierAnalysisContainer.getY() - 40, width, 40);
            histogramAnalysisTitle.setBGColor(Theme.ColorBgDark);
            histogramAnalysisTitle.setColor(Theme.ColorTextMain);
            histogramAnalysisTitle.setAsSubtitle();
            histogramAnalysisTitle.setX(histogramAnalysisTitle.getX() + 20);
            histogramAnalysisTitle.refresh();

            histogramAnalysisContainer = Container(self.parent, x, histogramAnalysisTitle.getY() - 220, width, 220);
            histogramAnalysisContainer.setDirection("column");
            histogramAnalysisContainer.setBGColor(Theme.ColorBgDark);
            histogramAnalysisContainer.setItemsAlignment("space-around");

            %% Options
            histogramVisBtn = Button(histogramAnalysisContainer.component, "Visualiser Histogramme", 0, 0, 0.85 * width, 35);
            histogramEqBtn = Button(histogramAnalysisContainer.component, "Égalisation", 0, 0, 0.85 * width, 35);
            adaptiveHistEqBtn = Button(histogramAnalysisContainer.component, "Égalisation Adaptative", 0, 0, 0.85 * width, 35);

            histogramAnalysisContainer.append(histogramVisBtn);
            histogramAnalysisContainer.append(histogramEqBtn);
            histogramAnalysisContainer.append(adaptiveHistEqBtn);

            % Event Listener
            histogramVisBtn.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(HistogramVisualization.getInstance())));
            histogramEqBtn.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(HistogramEqualization.getInstance())));
            adaptiveHistEqBtn.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(AdaptiveHistogramEqualization.getInstance())));

            histogramAnalysisContainer.render();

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
            if isequal(file, 0) || isequal(path, 0)
                return;
            end
            imwrite(self.getImage(), fullfile(path, file));
            
        end

        function self = setImage(self)
            [file, path] = uigetfile(
                        {'*.png;*.jpg;*.jpeg;*.bmp;*.gif', 'Fichiers image (*.png, *.jpg, *.jpeg, *.bmp, *.gif)'},
                        'Sélectionnez une image');

            if isequal(file, 0) || isequal(path, 0)
                return;
            end

            self.imageService = self.imageService.setImage(Image(strcat(path, file)));
            self.refreshImage();
        end

        function self = setupImageContainer(self)
            self.imageContainer = Container(self.parent, 0.2 * self.width + 20, 0, 0.6 * self.width, self.height - self.header.getHeight());
            self.imageContainer.setBGColor(Theme.ColorBgDark);
            self.imageContainer.render();

            self.imageAx = axes('Parent', self.imageContainer.component, 'Position', [0 0 1 1]);
            
            % Zoom buttons
            zoomInBtn = Button(self.parent, "+", 0.2 * self.width + 30, self.height - self.header.getHeight() - 50, 40, 40);
            zoomInBtn.setStyle('primary');
            zoomInBtn.set("Callback", @(event_, args) self.zoomIn());
            
            zoomOutBtn = Button(self.parent, "-", 0.2 * self.width + 80, self.height - self.header.getHeight() - 50, 40, 40);
            zoomOutBtn.setStyle('primary');
            zoomOutBtn.set("Callback", @(event_, args) self.zoomOut());

            self.imageContainer.render();
        end
        
        function zoomIn(self)
            self.zoomLevel = self.zoomLevel * 1.2;
            
            % Get current image size
            img = self.getImage();
            if isempty(img)
                return;
            end
            
            [h, w, ~] = size(img);
            
            % Calculate new limits (zoom towards center)
            centerX = w / 2;
            centerY = h / 2;
            
            rangeX = (w / self.zoomLevel) / 2;
            rangeY = (h / self.zoomLevel) / 2;
            
            xlim(self.imageAx, [max(1, centerX - rangeX), min(w, centerX + rangeX)]);
            ylim(self.imageAx, [max(1, centerY - rangeY), min(h, centerY + rangeY)]);
        end
        
        function zoomOut(self)
            self.zoomLevel = self.zoomLevel / 1.2;
            if self.zoomLevel < 1
                self.zoomLevel = 1;
                % Reset to full view
                img = self.getImage();
                if ~isempty(img)
                    [h, w, ~] = size(img);
                    xlim(self.imageAx, [1, w]);
                    ylim(self.imageAx, [1, h]);
                end
            else
                % Get current image size
                img = self.getImage();
                if isempty(img)
                    return;
                end
                
                [h, w, ~] = size(img);
                
                % Calculate new limits (zoom towards center)
                centerX = w / 2;
                centerY = h / 2;
                
                rangeX = (w / self.zoomLevel) / 2;
                rangeY = (h / self.zoomLevel) / 2;
                
                xlim(self.imageAx, [max(1, centerX - rangeX), min(w, centerX + rangeX)]);
                ylim(self.imageAx, [max(1, centerY - rangeY), min(h, centerY + rangeY)]);
            end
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
        
        function refreshImage(self, image)
            if nargin > 1
                self.imageService = self.imageService.setImage(image);
            end
            imshow(self.getImage(), "Parent", self.imageAx);
            axis(self.imageAx, 'image');  % Maintain aspect ratio
            set(self.imageAx, 'Position', [0 0 1 1]);
        end
        
        function toggleIntensityControlVisibility(self, visible)
            self.hideControls();
            self.intensityControl.toggleVisibility(visible);
        end

        function toggleContrastControlVisibility(self, visible)
            self.hideControls();
            self.constrastControl.toggleVisibility(visible);
        end
        
        function toggleSaturationControlVisibility(self, visible)
            self.hideControls();
            self.saturationControl.toggleVisibility(visible);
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

        function container = createLowPassControl(self, x, y, width, height, title)
            container = Container(self.parent, x, y, width, height, "column", 20, "center");
            container.setBGColor(Theme.ColorBgDark);

            %% slider (0-100%)
            slider = Slider(container.component, 0, 0, 0.9 * width, 40, 0, 100, 50);

            % Process
            slider.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(LowPassFrequencyFilter.getInstance(), get(slider, "value"), true)));

            %% Title
            title = Text(container.component, title, 0, 0, 0.9 * width, 40);
            title.setBGColor(Theme.ColorBgDark);
            title.setColor(Theme.ColorTextMain);

            container.append(slider);
            container.append(title);

            container.render();
        end

        function container = createHighPassControl(self, x, y, width, height, title)
            container = Container(self.parent, x, y, width, height, "column", 20, "center");
            container.setBGColor(Theme.ColorBgDark);

            %% slider (0-100%)
            slider = Slider(container.component, 0, 0, 0.9 * width, 40, 0, 100, 10);

            % Process
            slider.set("Callback", @(event_, args) self.refreshImage(self.imageService.process(HighPassFrequencyFilter.getInstance(), get(slider, "value"), true)));

            %% Title
            title = Text(container.component, title, 0, 0, 0.9 * width, 40);
            title.setBGColor(Theme.ColorBgDark);
            title.setColor(Theme.ColorTextMain);

            container.append(slider);
            container.append(title);

            container.render();
        end

        function container = createBandPassControl(self, x, y, width, height)
            container = Container(self.parent, x, y, width, height, "column", 20, "center");
            container.setBGColor(Theme.ColorBgDark);

            %% Min slider
            minSlider = Slider(container.component, 0, 0, 0.9 * width, 40, 0, 100, 10);
            minTitle = Text(container.component, "Min (%)", 0, 0, 0.9 * width, 40);
            minTitle.setBGColor(Theme.ColorBgDark);
            minTitle.setColor(Theme.ColorTextMain);

            %% Max slider
            maxSlider = Slider(container.component, 0, 0, 0.9 * width, 40, 0, 100, 50);
            maxTitle = Text(container.component, "Max (%)", 0, 0, 0.9 * width, 40);
            maxTitle.setBGColor(Theme.ColorBgDark);
            maxTitle.setColor(Theme.ColorTextMain);

            % Process - create struct with min and max
            callback = @(event_, args) self.refreshImage(self.imageService.process(BandPassFrequencyFilter.getInstance(), struct("min", get(minSlider, "value"), "max", get(maxSlider, "value")), true));
            minSlider.set("Callback", callback);
            maxSlider.set("Callback", callback);

            container.append(minSlider);
            container.append(minTitle);
            container.append(maxSlider);
            container.append(maxTitle);

            container.render();
        end

        function toggleLowPassControlVisibility(self, visible)
            self.hideControls();
            self.lowPassControl.toggleVisibility(visible);
        end

        function toggleHighPassControlVisibility(self, visible)
            self.hideControls();
            self.highPassControl.toggleVisibility(visible);
        end

        function toggleBandPassControlVisibility(self, visible)
            self.hideControls();
            self.bandPassControl.toggleVisibility(visible);
        end

        function hideControls(self)
            self.intensityControl.toggleVisibility(false);
            self.constrastControl.toggleVisibility(false);
            self.saturationControl.toggleVisibility(false);
            self.resizeControl.toggleVisibility(false);
            self.rotateControl.toggleVisibility(false);
            self.kernelControl.toggleVisibility(false);
            self.lowPassControl.toggleVisibility(false);
            self.highPassControl.toggleVisibility(false);
            self.bandPassControl.toggleVisibility(false);
        end
    end
end
