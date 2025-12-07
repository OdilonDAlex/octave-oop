classdef FourierPhaseSpectrum < ImageProcessor

    methods (Static)
        function out = getInstance()
            persistent instance;
            if isempty(instance)
                instance = FourierPhaseSpectrum();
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
            phase = angle(F_shifted);
            
            figure("Name", "Spectre de Phase FFT", "NumberTitle", "off");
            imshow(phase, []);
            colormap(hsv);
            colorbar;
            title('Spectre de Phase FFT');
            
            out = image;
        end
    end
end
