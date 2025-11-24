classdef ElementaryTransformation < ImageProcessor
    
    methods (Static)
        function out = geometricTransformation(image, params)
            switch(params.operation)
                case "transposition"
                    edited = image.value';
                case "rotation"
                    edited = imrotate(image.value, params.value);
                case "flip"
                    if strcmpi(params.value, "horizontal")
                        edited = fliplr(image.value);
                    else
                        edited = flipud(image.value);
                    end       
                case "resize"
                    edited = imresize(image.value, params.value);
            end

            image_ = Image(edited);
            image_.setPath(image.path);
            out = image_;
        end
    end

    methods
        function out = apply(self, image, params)
            if nargin < 3
                error("Invalid parameters");
            end

            out = ElementaryTransformation.geometricTransformation(image, params);
        end
    end

end