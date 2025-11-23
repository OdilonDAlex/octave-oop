classdef Image < handle
    properties
        value;
        path = "";
    end

    methods
        function self = Image(param)
            if ischar(param)
                self.path = param;
                self.value = imread(param);
            else
                self.value = param; % arg n'est pas le path de l'image
            end

        end

        function self = setValue(self, value)
            self.value = value;
        end

        function show(self)
            imshow(self.value);
            pause;
        end

        function self = setPath(self, path)
            self.path = path;
        end
    end
end
