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

            container.setBGColor([(40/255) (42/255) (58/255)])

            self.createButtons();

            container.append(self.importButton);
            container.append(self.exportButton);

            self.parent = parent;
            container.render();

        end

        function self = createButtons(self)
            self.importButton = Button(self.component, "Importer", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight());
            self.importButton.setColor([(40/255) (42/255) (58/255)]);
            self.importButton.setBGColor([(242/255) (242/255) (242/255)]);

            self.exportButton = Button(self.component, "Exporter", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight());
            self.exportButton.setColor([(40/255) (42/255) (58/255)]);
            self.exportButton.setBGColor([(242/255) (242/255) (242/255)]);
        end
    end

end