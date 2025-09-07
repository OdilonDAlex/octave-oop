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

        function out = process(self, imageProcessor, params)
            if nargin < 3
                out = imageProcessor.process(self.image.value);
            else
                out = imageProcessor.process(self.image.value, params);
            end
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