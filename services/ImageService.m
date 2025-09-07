classdef ImageService
    properties
        image;
    end

    methods
        function self = ImageService(image)
            if nargin < 1
                error('image parameter is mandatory when creating imageService')
            end
            self.image = image;
        end

        function process(self, imageProcessor, params)
            imageProcessor.process(self.image.value, params);
        end

        function out = filter(self, imageFilter, params)
            if nargin < 3
                out = imageFilter.filter(self.image.value);
            else
                out = imageFilter.filter(self.image.value, params);
            end
        end
    end
end