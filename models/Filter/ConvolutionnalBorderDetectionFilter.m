classdef ConvolutionnalBorderDetectionFilter < ConvolutionnalFilter

    methods (Static)
        function out = getInstance()
            persistent instance;

            if isempty(instance)
                instance = ConvolutionnalBorderDetectionFilter();
            end

            out = instance;
        end
    end

    methods
        function out = apply(self, image, params)

            if nargin < 2
                error('Invalid parameters');
            end

            convFilterMethod = "";
            if nargin == 2
                convFilterMethod = "sobel";
            else
                if params == 1
                    convFilterMethod = "laplacian";
                elseif params == 2
                    convFilterMethod = "prewitt";
                elseif params == 3
                    convFilterMethod = "sobel";
                else
                    convFilterMethod = tolower(params);
                end
            end

            printf("CUSTOM BORDER DETECTION"); disp(convFilterMethod);

            switch(convFilterMethod)
                case "sobel"
                    kernel = [-1, -2, -1; 0, 0, 0; 1, 2, 1];
                case "prewitt"
                    kernel = [-1, -1, -1; 0, 0, 0; 1, 1, 1];
                case "laplacian"
                    kernel = [0, 1, 0; 1, -4, 1; 0, 1, 0];
                otherwise
                    kernel = [0, 1, 0; 1, -4, 1; 0, 1, 0];
            end

            printf("CONVOLUTIOn_BORDER_DETECTION: image type: "); disp(class(image));
            out = ConvolutionnalBorderDetectionFilter.convFilter(image, kernel);
        end
    end
end