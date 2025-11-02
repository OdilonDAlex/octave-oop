classdef ElementaryTransformation < ImageProcessor
    
    methods (Static)
        function out = geometricTransformation(image, params)
            switch(params.operation)
                case "transposition"
                    edited = image';
                case "rotation"
                    edited = rot90(image, params.value);
                case "flip"
                    if strcmpi(params.value, "horizontal")
                        edited = fliplr(image);
                    else
                        edited = flipud(image);
                    end       
                case "resize"
                    edited = imresize(image, params.value);
            end

            out = Image(edited);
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