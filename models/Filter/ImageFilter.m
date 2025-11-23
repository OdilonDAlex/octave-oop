classdef (Abstract) ImageFilter < ImageModifier
    properties
    end

    methods (Static)
        function out = getInstance()
            persistent instance;

            if isempty(instance)
                instance = ImageFilter();
            end

            out = instance;
        end
    end

    methods
        function out = filter(self, image, params)
            if nargin < 0
                error('Image argument is mandatory')
            end

            if nargin < 3
                out = self.apply(image.value);
            else
                out = self.apply(image.value, params);
            end
        end
    end
end