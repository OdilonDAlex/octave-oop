classdef Resize < ElementaryTransformation

    methods (Static)
        function out = getInstance()
            persistent instance;

            if isempty(instance)
                instance = Resize();
            end

            out = instance; 
        end
    end

    methods
        function out = apply(self, image, params)
            if nargin < 3
                error("Invalid parameters");
            end

            out = ReflexionTransformation.geometricTransformation(image, struct("operation", "resize", "value", params));
        end
    end
end