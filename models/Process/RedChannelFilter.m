classdef RedChannelFilter < ImageProcessor

    methods (Static)
        function out = getInstance()
            persistent instance;

            if isempty(instance)
                instance = RedChannelFilter();
            end

            out = instance;
        end

    end

    methods
        function out = apply(self, image)
            % Isolate red channel by zeroing out green and blue channels
            printf("Red channel isolation...\n");
            
            % Get image data
            img_data = image.value;
            
            % Check if image is RGB (3 channels)
            if size(img_data, 3) == 3
                % Keep red channel, zero out green and blue
                img_data(:, :, 2) = 0;  % Green channel
                img_data(:, :, 3) = 0;  % Blue channel
            else
                warning("Image is not RGB. No modification applied.");
            end
            
            % Create new Image object
            image_ = Image(img_data);
            image_.setPath(image.path);
            out = image_;
        end
    end
end
