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

            container.setBGColor(Theme.ColorBgDark)

            self.createButtons();

            container.append(self.importButton);
            container.append(self.exportButton);

            self.parent = parent;
            container.render();

        end

        function self = createButtons(self)
            self.importButton = Button(self.component, "Importer", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight());
            self.importButton.setStyle('primary');

            self.exportButton = Button(self.component, "Exporter", 0, 0, Utils.getButtonWidth(), Utils.getButtonHeight());
            self.exportButton.setStyle('secondary');
        end
    end

end