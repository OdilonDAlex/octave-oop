classdef (Abstract) ImageModifier

    properties
        image
    end

    methods
        function self = ImageModifier(image)
            self.image = image
        end

        function image = apply()
        end
    end
end