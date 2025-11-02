classdef ReflexionTransformation < ElementaryTransformation

    methods (Static)
        function out = getInstance()
            persistent instance;

            if isempty(instance)
                instance = ReflexionTransformation();
            end

            out = instance; 
        end
    end

    methods
        function out = apply(self, image, params)
            if nargin < 2
                error("Invalid parameters");
            end


            if nargin == 2
                orientation = "horizontal";
            else
                orientation = params;
            end


            out = ReflexionTransformation.geometricTransformation(image, struct("operation", "flip", "value", orientation));
        end
    end
end