classdef SaturationTransformation < ImageProcessor

    methods (Static)
        function out = getInstance()
            persistent instance;
            if isempty(instance)
                instance = SaturationTransformation();
            end
            out = instance;
        end
    end

    methods
        function image = apply(self, image, factor)
            % factor: saturation multiplier (0 = grayscale, 1 = original, >1 = more saturated)
            if nargin < 3
                factor = 1.5;
            end
            
            img_data = image.value;
            
            % Convert to double for processing
            if ~isfloat(img_data)
                img_data = im2double(img_data);
            end
            
            % Only process if image is RGB
            if size(img_data, 3) == 3
                % Convert RGB to HSV
                hsv_img = rgb2hsv(img_data);
                
                % Adjust saturation (S channel)
                hsv_img(:,:,2) = hsv_img(:,:,2) * factor;
                
                % Clamp saturation to [0, 1]
                hsv_img(:,:,2) = min(max(hsv_img(:,:,2), 0), 1);
                
                % Convert back to RGB
                img_data = hsv2rgb(hsv_img);
                
                % Convert back to uint8
                img_data = im2uint8(img_data);
            end
            
            new_image = Image(img_data);
            new_image.setPath(image.path);
            image = new_image;
        end
    end
end
