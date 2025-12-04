classdef Nav < BaseComponent
    properties 
        parent;
        processButton;
        filterButton;
        modifyButton;
        bgColor = [0.04 0.04 0.04];
    end

    methods
        function self = Nav(parent, x, y, width, height)
            container = Container(parent, x, y, width, height, "row", 20, "center");
            container.setBGColor([0.96 0.97 0.98]);
            container.setItemsAlignment("center");
            self.component = container.component;

            self.createButtons();

            container.append(self.filterButton);
            container.append(self.processButton);
            % container.append(self.modifyButton);

            self.parent = parent;
            container.render();
        end

        function createButtons(self)

            self.filterButton = Button(self.component, "Filtrer", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight(), true);
            self.filterButton.setColor([0.98 0.98 0.99]);
            self.filterButton.setBGColor([0.25 0.50 0.85]);

            self.processButton = Button(self.component, "Traiter", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight(), true);
            self.processButton.setColor([0.98 0.98 0.99]);
            self.processButton.setBGColor([0.25 0.50 0.85]);

            % self.modifyButton = Button(self.component, "Modifier", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight());
            % self.modifyButton.setColor([1 1 1]);
            % self.modifyButton.setBGColor(self.bgColor);
        end
    end

end