classdef FourierMagnitudeSpectrum < ImageProcessor

    methods (Static)
        function out = getInstance()
            persistent instance;
            if isempty(instance)
                instance = FourierMagnitudeSpectrum();
            end
            out = instance;
        end
    end

    methods
        function out = apply(self, image)
            img_data = image.value;
            
            if size(img_data, 3) == 3
                img_data = rgb2gray(img_data);
            end
            
            img_data = double(img_data);
            F = fft2(img_data);
            F_shifted = fftshift(F);
            magnitude = log(1 + abs(F_shifted));
            magnitude = (magnitude - min(magnitude(:))) / (max(magnitude(:)) - min(magnitude(:)));
            
            figure("Name", "Spectre de Magnitude FFT", "NumberTitle", "off");
            imshow(magnitude, []);
            colormap(jet);
            colorbar;
            title('Spectre de Magnitude FFT');
            
            out = image;
        end
    end
end
