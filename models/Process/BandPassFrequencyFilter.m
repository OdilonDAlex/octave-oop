classdef BandPassFrequencyFilter < ImageProcessor

    methods (Static)
        function out = getInstance()
            persistent instance;
            if isempty(instance)
                instance = BandPassFrequencyFilter();
            end
            out = instance;
        end
    end

    methods
        function out = apply(self, image, params)
            min_cutoff = params.min;
            max_cutoff = params.max;
            
            img_data = image.value;
            [rows, cols, channels] = size(img_data);
            is_rgb = (channels == 3);
            
            img_data = double(img_data);
            filtered_data = zeros(size(img_data));
            
            for ch = 1:channels
                if is_rgb
                    channel_data = img_data(:, :, ch);
                else
                    channel_data = img_data;
                end
                
                F = fft2(channel_data);
                F_shifted = fftshift(F);
                
                [X, Y] = meshgrid(1:cols, 1:rows);
                center_x = cols / 2;
                center_y = rows / 2;
                
                D = sqrt((X - center_x).^2 + (Y - center_y).^2);
                max_radius = sqrt(rows^2 + cols^2) / 2;
                
                min_radius = (min_cutoff / 100) * max_radius;
                max_radius_cutoff = (max_cutoff / 100) * max_radius;
                
                mask = double((D > min_radius) & (D <= max_radius_cutoff));
                F_filtered = F_shifted .* mask;
                filtered_channel = real(ifft2(ifftshift(F_filtered)));
                
                if is_rgb
                    filtered_data(:, :, ch) = filtered_channel;
                else
                    filtered_data = filtered_channel;
                end
            end
            
            filtered_data = filtered_data + 128;
            filtered_data = max(0, min(255, filtered_data));
            filtered_data = uint8(filtered_data);
            
            image_ = Image(filtered_data);
            image_.setPath(image.path);
            out = image_;
        end
    end
end
