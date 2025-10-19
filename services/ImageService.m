classdef ImageService < handle
    properties
        image;
    end

    methods

        function self = ImageService(image)
            if nargin >= 1
                self.image = image;
            end
        end

        function out = process(self, imageProcessor, params)
            if nargin < 3
                out = imageProcessor.process(self.image.value);
            else
                out = imageProcessor.process(self.image.value, params);
            end
        end

        function setImage(self, image)
            self.image = image;
        end

        function out = filter(self, imageFilter, params)
            if nargin < 3
                out = imageFilter.filter(self.image.value);
            else
                out = imageFilter.filter(self.image.value, params);
            end
        end

        function imageValue = getImage(self)
            imageValue = self.image.value;
        end
    end
end
