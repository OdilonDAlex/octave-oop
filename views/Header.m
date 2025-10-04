classdef Header < BaseComponent

    properties
        parent;
        exportButton;
        importButton;
    end

    methods
        function self = Header(parent, x, y, width, height)
            container = Container(parent, x, y, width, height, "row", 20, "end");
            self.component = container.component;

            self.createButtons();

            container.append(self.importButton);
            container.append(self.exportButton);

            self.parent = parent;
            container.render();

        end

        function createButtons(self)
            self.importButton = Button(self.component, "Importer", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight());
            self.importButton.setColor([1 1 1]);
            self.importButton.setBGColor([0.04 0.04 0.04]);

            self.exportButton = Button(self.component, "Exporter", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight());
            self.exportButton.setColor([1 1 1]);
            self.exportButton.setBGColor([0.04 0.04 0.04]);
        end
    end

end