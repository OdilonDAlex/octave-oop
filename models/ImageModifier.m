classdef (Abstract) ImageModifier < handle
    properties
    end

    methods
        function out = apply(self, image, params)   
            error("apply is an abstract methods")
        end
    end
end