classdef NegativeTrasnformation < LinearTransformation
    methods (Static)
        function out = getInstance()
            persistent instance;

            if isempty(instance)
                instance = NegativeTrasnformation();
            end

            out = instance;
        end

    end
    
    methods
        function out = apply(self, image)
            out = NegativeTrasnformation.linearTransform(image, struct("reverse", true, "scalar", 255, "operation", "-"));
        end
    end
end