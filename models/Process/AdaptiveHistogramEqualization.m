classdef AdaptiveHistogramEqualization < ImageProcessor

    methods (Static)
        function out = getInstance()
            persistent instance;
            if isempty(instance)
                instance = AdaptiveHistogramEqualization();
            end
            out = instance;
        end
    end

    methods
        function out = apply(self, image)
            img_data = image.value;
            [rows, cols, channels] = size(img_data);
            
            % Robust conversion to uint8
            if isfloat(img_data)
                if max(img_data(:)) > 1.0
                    % Assume 0-255 range double -> direct cast
                    img_data = uint8(img_data);
                else
                    % Assume 0-1 range double -> scale to 0-255
                    img_data = im2uint8(img_data);
                end
            elseif ~isa(img_data, 'uint8')
                % Other integer types
                img_data = im2uint8(img_data);
            end
            
            if channels == 3
                r = self.processChannel(img_data(:,:,1), rows, cols);
                g = self.processChannel(img_data(:,:,2), rows, cols);
                b = self.processChannel(img_data(:,:,3), rows, cols);
                equalized_data = cat(3, r, g, b);
            else
                equalized_data = self.processChannel(img_data, rows, cols);
            end
            
            image_ = Image(equalized_data);
            image_.setPath(image.path);
            out = image_;
        end
        
        function result = processChannel(self, channel, rows, cols)
            tile_size = 32; 
            num_tiles_rows = ceil(rows / tile_size);
            num_tiles_cols = ceil(cols / tile_size);
            
            result = zeros(rows, cols, 'uint8');
            
            for i = 1:num_tiles_rows
                for j = 1:num_tiles_cols
                    row_start = (i-1) * tile_size + 1;
                    row_end = min(i * tile_size, rows);
                    col_start = (j-1) * tile_size + 1;
                    col_end = min(j * tile_size, cols);
                    
                    tile = channel(row_start:row_end, col_start:col_end);
                    
                    if ~isempty(tile)
                        % histeq on uint8 tile returns uint8
                        eq_tile = histeq(tile, 256);
                        result(row_start:row_end, col_start:col_end) = eq_tile;
                    end
                end
            end
        end
    end
end
