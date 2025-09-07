classdef ConvolutionnalFilter < ImageFilter

    methods (Static)
        function out = getInstance()
            persistent instance;

            if isempty(instance)
                instance = ConvolutionnalFilter();
            end

            out = instance;
        end

        function out = convFilter(image, kernel)
            disp(kernel);
            out = Image(conv2(double(rgb2gray(image)), kernel, 'same'));
        end
    end

    methods
        function out = apply(self, image, params)

            if nargin < 3
                error('Invalid parameters');
            end

            out = ConvolutionnalFilter.convFilter(image, params);
        end
    end
end