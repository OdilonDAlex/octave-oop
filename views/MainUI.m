classdef MainUI

    properties
        title;
        width;
        height;
        parent;
        leftside;
        header;
        rightSide;
        nav;
    end

    methods
        function self = MainUI(title, width, height)
            self.title = title;
            self.width = width;
            self.height = height;
        end
        function render(self)
            self.createLayout();
            % self.setupHeaderPanel();
        end

        function createLayout(self)
            ScreenWidth = get(0,'screensize')(3);
            ScreenHeight = get(0,'screensize')(4);
            xPos = (ScreenWidth - self.width) / 2;
            yPos = (ScreenHeight - self.height) / 2;
            self.parent = figure("Name", self.title, "NumberTitle", "off", "Menubar", "None", "Position", [xPos yPos self.width self.height]);
            position = self.getParentPosition();
            width = position(3);
            self.header = Header(self.parent, 0, self.height - 60, self.width, 60);
            self.nav = Nav(self.parent, 0.333 * self.width, 60, 0.333 * self.width, 60);
        end

        function position = getParentPosition(self)
            position = get(self.parent, "Position");
        end
 
    end

end