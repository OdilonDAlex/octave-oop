classdef Header < BaseComponent

    properties
        parent;
        exportButton;
        importButton;
    end

    methods
        function self = Header(parent, x, y, width, height)
            self.component = uipanel("Parent", parent, "Units", "pixels", "Position", [x y width height]);
            self.parent = parent;
            self.createButtons();
        end

        function createButtons(self)
            position = get(self.component, "Position");
            importButtonStartX = 0.76 * position(3);
            importButtonStartY = 0.1 * position(4);
            self.importButton = Button(self.component, "Importer", importButtonStartX, importButtonStartY, 0.11 * position(3), 0.8 * position(4));
            self.importButton.setColor([1 1 1]);
            self.importButton.setBGColor([0.04 0.04 0.04]);

            self.exportButton = Button(self.component, "Exporter", importButtonStartX + (0.12 * position(3)), importButtonStartY, 0.11 * position(3), 0.8 * position(4));
            self.exportButton.setColor([1 1 1]);
            self.exportButton.setBGColor([0.04 0.04 0.04]);
        end
    end

end