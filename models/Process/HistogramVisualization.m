classdef HistogramVisualization < ImageProcessor

    methods (Static)
        function out = getInstance()
            persistent instance;
            if isempty(instance)
                instance = HistogramVisualization();
            end
            out = instance;
        end
    end

    methods
        function out = apply(self, image)
            img_data = image.value;
            
            % Create wide figure
            figure("Name", "Histogrammes RGB Séparés", "NumberTitle", "off", ...
                   "Position", [100, 100, 1200, 400]);
            
            % Check if image is RGB or grayscale
            if size(img_data, 3) == 3
                % RGB image - extract channels
                red_channel = img_data(:,:,1);
                green_channel = img_data(:,:,2);
                blue_channel = img_data(:,:,3);
                
                % --- Canal Rouge (Gauche) ---
                subplot(1, 3, 1);
                [counts, x] = imhist(red_channel);
                bar(x, counts, 'FaceColor', 'r', 'EdgeColor', 'none');
                title('Canal Rouge', 'FontSize', 12, 'FontWeight', 'bold', 'Color', 'r');
                xlabel('Intensité (0-255)');
                ylabel('Nombre de pixels');
                xlim([0 255]);
                grid on;

                % --- Canal Vert (Milieu) ---
                subplot(1, 3, 2);
                [counts, x] = imhist(green_channel);
                bar(x, counts, 'FaceColor', 'g', 'EdgeColor', 'none');
                title('Canal Vert', 'FontSize', 12, 'FontWeight', 'bold', 'Color', 'g');
                xlabel('Intensité (0-255)');
                xlim([0 255]);
                grid on;

                % --- Canal Bleu (Droite) ---
                subplot(1, 3, 3);
                [counts, x] = imhist(blue_channel);
                bar(x, counts, 'FaceColor', 'b', 'EdgeColor', 'none');
                title('Canal Bleu', 'FontSize', 12, 'FontWeight', 'bold', 'Color', 'b');
                xlabel('Intensité (0-255)');
                xlim([0 255]);
                grid on;
                
            else
                % Grayscale image - Single plot
                subplot(1, 1, 1);
                [counts, x] = imhist(img_data);
                bar(x, counts, 'FaceColor', [0.3 0.3 0.3], 'EdgeColor', 'none');
                title('Niveaux de Gris', 'FontSize', 14, 'FontWeight', 'bold');
                xlabel('Intensité (0-255)');
                ylabel('Nombre de pixels');
                xlim([0 255]);
                grid on;
            end
            
            out = image;
        end
    end
end
