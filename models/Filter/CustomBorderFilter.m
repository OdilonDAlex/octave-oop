classdef CustomBorderFilter < ImageFilter
    properties
    end

    methods (Static)
        function out = getInstance()
            persistent instance;

            if isempty(instance)
                instance = CustomBorderFilter();
            end

            out = instance;
        end
    end

    methods
        function out = apply(self, image, params)
            if nargin < 2
                error('Invalid parametres');
            end

            if nargin == 2
                customBorderFilterMethod = "canny";
            else
                customBorderFilterMethod = params;
            end

            out = Image(edge(rgb2gray(image), customBorderFilterMethod));
        end
    end
end