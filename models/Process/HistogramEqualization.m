classdef HistogramEqualization < ImageProcessor

    methods (Static)
        function out = getInstance()
            persistent instance;
            if isempty(instance)
                instance = HistogramEqualization();
            end
            out = instance;
        end
    end

    methods
        function out = apply(self, image)
            img_data = image.value;
            [rows, cols, channels] = size(img_data);
            
            if channels == 3
                r = histeq(img_data(:,:,1));
                g = histeq(img_data(:,:,2));
                b = histeq(img_data(:,:,3));
                equalized_data = cat(3, r, g, b);
            else
                equalized_data = histeq(img_data);
            end
            
            image_ = Image(equalized_data);
            image_.setPath(image.path);
            out = image_;
        end
    end
end
