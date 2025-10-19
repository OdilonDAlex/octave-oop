classdef Image < handle
    properties
        value;
    end

    methods
        function self = Image(param)
            if ischar(param)
                self.value = imread(param);
            else
                self.value = param; % arg n'est pas le path de l'image
            end

        end

        function show(self)
            imshow(self.value);
            pause;
        end
    end
end
