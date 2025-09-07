classdef AppController
    properties
        imageService;
    end

    methods
        function self = AppController(imageService)
            self.imageService = imageService;
        end

    end
end