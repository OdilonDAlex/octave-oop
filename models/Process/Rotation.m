classdef Rotation < ElementaryTransformation

    methods (Static)
        function out = getInstance()
            persistent instance;

            if isempty(instance)
                instance = Rotation();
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
                params = 1;
            end

            out = ReflexionTransformation.geometricTransformation(image, struct("operation", "rotation", "value", params));
        end
    end
end