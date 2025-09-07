classdef LinearTransformation < ImageProcessor
    properties
    end

    methods (Static)
        % params format
        %  { "scalar": number( can be negative), 
        % "opeartion": "+" | "*" | "/", 
        % "reverse": bool }
        function out = linearTransform(image, params)

            if ~isfield(params, "scalar")
                error("Scalar params field is required")
            end

            switch(params.operation)
                case "-"
                    if params.reverse == true
                        image = params.scalar - image;
                    else
                        image = image - scalar;
                    end
                case "+"
                    image = image + params.scalar;
                case "*"
                    if params.reverse == true
                        image = params.scarar * image;
                    else
                        image = image * params.scarar;
                    end
                case "/"
                    image = image / params.scalar;
            end

            out = Image(image);
        end
    end

    methods
        
        function out = apply(self, image, params)
        
            if nargin < 3
                error("Invalid parameters");
            end

            LinearTransformation.linearTransform(image, params);
        end
    end
end