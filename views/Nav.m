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
            container.setBGColor([1 1 1]);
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
            self.filterButton.setColor([(40/255) (42/255) (58/255)]);
            self.filterButton.setBGColor([(242/255) (242/255) (242/255)]);

            self.processButton = Button(self.component, "Traiter", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight(), true);
            self.processButton.setColor([(40/255) (42/255) (58/255)]);
            self.processButton.setBGColor([(242/255) (242/255) (242/255)]);

            % self.modifyButton = Button(self.component, "Modifier", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight());
            % self.modifyButton.setColor([1 1 1]);
            % self.modifyButton.setBGColor(self.bgColor);
        end
    end

end