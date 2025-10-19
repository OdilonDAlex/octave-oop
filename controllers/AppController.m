classdef AppController < handle
    properties
        imageService;
        ui;
    end

    methods
        function self = AppController(imageService)
             if nargin > 0
                self.imageService = imageService;
            end
        end


        function setUi(self, ui)
            self.ui = ui;
            
            if  self.imageService
                self.ui.setImageService(self.imageService);
            end
        end    
    end
end