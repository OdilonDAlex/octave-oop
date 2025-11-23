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

            printf("Linear transformation...\n")

            switch(params.operation)
                case "-"
                    if params.reverse == true
                        image.value = params.scalar - image.value;
                    else
                        image.value = image.value - scalar;
                    end
                case "+"
                    printf("Class of image: "); disp(class(image));
                    printf("\nScalar: %.2f\n", params.scalar);
                    image.value = image.value + params.scalar;
                case "*"
                    if params.reverse == true
                        image.value = params.scalar * image.value;
                    else
                        image.value = image.value * params.scalar;
                    end
                case "/"
                    image.value = image.value / params.scalar;
            end

            image_ = Image(image.value);
            image_.setPath(image.path); 
            out = image_;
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