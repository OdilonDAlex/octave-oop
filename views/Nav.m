classdef Nav < BaseComponent
    properties 
        parent;
        processButton;
        filterButton;
        modifyButton;
        bgColor = [0.3 0.3 0.3];
    end

    methods
        function self = Nav(parent, x, y, width, height)
            self.component = uipanel("Parent", parent, "Units", "pixels", "Position", [x y width height], "BackgroundColor", [1 1 1]);
            self.createButtons();
        end

        function createButtons(self)
            position = get(self.component, "Position");
            
            filterButtonStartX = 0.025 * position(1);
            filterButtonStartY = 0.1 * position(2);

            self.filterButton = Button(self.component, "Filtrer", filterButtonStartX, filterButtonStartY, 0.3 * position(3), 0.8 * position(4), true);
            self.filterButton.setColor([1 1 1]);
            self.filterButton.setBGColor(self.bgColor);

            self.processButton = Button(self.component, "Traiter", filterButtonStartX + 0.325 * position(3), filterButtonStartY, 0.3 * position(3), 0.8 * position(4), true);
            self.processButton.setColor([1 1 1]);
            self.processButton.setBGColor(self.bgColor);

            self.modifyButton = Button(self.component, "Modifier", filterButtonStartX + 0.65 * position(3), filterButtonStartY, 0.3 * position(3), 0.8 * position(4), true);
            self.modifyButton.setColor([1 1 1]);
            self.modifyButton.setBGColor(self.bgColor);
        end
    end

end