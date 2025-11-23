classdef ConstrastTransformation < LinearTransformation

    methods (Static)
        function out = getInstance()
            persistent instance;

            if isempty(instance)
                instance = ConstrastTransformation();
            end

            out = instance; 
        end

    end

    methods
        function out = apply(self, image, params)
            if nargin < 3
                error("Invalid parameters");
            end

            out = ConstrastTransformation.linearTransform(image, struct("operation", "*", "scalar", params, "reverse", false));
        end
    end

end