classdef GreenChannelFilter < ImageProcessor

    methods (Static)
        function out = getInstance()
            persistent instance;

            if isempty(instance)
                instance = GreenChannelFilter();
            end

            out = instance;
        end

    end

    methods
        function out = apply(self, image)
            % Isolate green channel by zeroing out red and blue channels
            printf("Green channel isolation...\n");
            
            % Get image data
            img_data = image.value;
            
            % Check if image is RGB (3 channels)
            if size(img_data, 3) == 3
                % Keep green channel, zero out red and blue
                img_data(:, :, 1) = 0;  % Red channel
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
