classdef AppController < handle
    properties
        imageService;
        ui;
    end

    methods
        function self = AppController(imageService)
            self.imageService = imageService;
        end


        function setUi(self, ui)
            self.ui = ui;
            self.ui.setImageService(self.imageService);
        end
    end
end