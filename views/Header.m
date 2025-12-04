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

            container.setBGColor([0.12 0.15 0.22])

            self.createButtons();

            container.append(self.importButton);
            container.append(self.exportButton);

            self.parent = parent;
            container.render();

        end

        function self = createButtons(self)
            self.importButton = Button(self.component, "Importer", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight());
            self.importButton.setColor([0.98 0.98 0.99]);
            self.importButton.setBGColor([0.25 0.50 0.85]);

            self.exportButton = Button(self.component, "Exporter", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight());
            self.exportButton.setColor([0.98 0.98 0.99]);
            self.exportButton.setBGColor([0.45 0.35 0.75]);
        end
    end

end