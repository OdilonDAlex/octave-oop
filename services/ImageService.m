classdef ImageService < handle
    properties
        image;
        original_image;
    end

    methods

        function self = ImageService(image)
            if nargin >= 1
                self.image = image;
            end
        end

        function out = process(self, imageProcessor, params, keep_original)
            if nargin < 3
                out = imageProcessor.process(self.image);
            else
                if nargin == 4 && keep_original
                    printf("BEFORE: Type of the image: "); disp(class(self.image));
                    printf("BEFORE: Type of the original_image: "); disp(class(self.original_image));
                    self = self.setImage(self.original_image);
                    printf("AFTER: Type of the image: "); disp(class(self.image));
                    printf("AFTER: Type of the original_image: "); disp(class(self.original_image));
                end
                out = imageProcessor.process(self.image, params);
            end
        end

        function self = setImage(self, image)
            self.image = image;
            self.original_image = Image(image.path);
        end

        function out = filter(self, imageFilter, params, keep_original)
            if nargin < 3
                out = imageFilter.filter(self.image);
            else
                if nargin == 4 && keep_original
                    self = self.setImage(self.original_image);
                end
                out = imageFilter.filter(self.image, params);
            end
        end

        function imageValue = getImage(self)
            imageValue = self.image.value;
        end

        function self = resetImage(self)
            self = self.setImage(self.original_image);
        end
    end
end
