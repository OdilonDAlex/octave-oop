classdef (Abstract) ImageProcessor < ImageModifier
    properties
    end

    methods
        function out = process(self, image, params)
            if nargin < 2
                error('Invalid parameters');
            end

            if nargin == 2
                out = self.apply(image);
            else
                out = self.apply(image, params);
            end

        end
    end
end