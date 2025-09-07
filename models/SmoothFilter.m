classdef SmoothFilter < ConvolutionnalFilter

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
                error('Invalid parameters')
            end

            convFilterMethod = "";
            if nargin == 2
                convFilterMethod = "means";
            else
                convFilterMethod = tolower(params);
            end

            if convFilterMethod == "means"
                out = SmoothFilter.convFilter(image, kernel);
            else
                out = imgaussfilt(image, 1); 
            end
            
        end
    end
        
end