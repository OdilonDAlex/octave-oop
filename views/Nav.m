classdef Nav < BaseComponent
    properties 
        parent;
        processButton;
        filterButton;
        analysisButton;
        modifyButton;
    end

    methods
        function self = Nav(parent, x, y, width, height)
            container = Container(parent, x, y, width, height, "row", 20, "center");
            container.setBGColor(Theme.ColorBgLighter);
            container.setItemsAlignment("center");
            self.component = container.component;

            self.createButtons();

            container.append(self.filterButton);
            container.append(self.processButton);
            container.append(self.analysisButton);

            self.parent = parent;
            container.render();
        end

        function createButtons(self)

            self.filterButton = Button(self.component, "Filtrer", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight(), true);
            self.filterButton.setStyle('primary');

            self.processButton = Button(self.component, "Traiter", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight(), true);
            self.processButton.setStyle('primary');

            self.analysisButton = Button(self.component, "Analyse", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight(), true);
            self.analysisButton.setStyle('primary');
        end
    end

end