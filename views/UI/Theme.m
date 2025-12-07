classdef Theme
    properties (Constant)
        % Colors
        ColorPrimary = [0.29 0.56 0.89]; % Blue
        ColorSecondary = [0.55 0.40 0.85]; % Purple
        ColorSuccess = [0.20 0.70 0.55]; % Teal
        ColorDanger = [0.85 0.25 0.30]; % Red
        ColorWarning = [0.95 0.75 0.20]; % Yellow
        
        ColorBgDark = [0.11 0.13 0.18]; % Main Background
        ColorBgDarker = [0.08 0.10 0.14]; % Darker Background (e.g. for inputs)
        ColorBgLighter = [0.15 0.17 0.22]; % Lighter Background (e.g. for panels/nav)
        ColorBgButton = [0.20 0.22 0.28]; % Default button background in dark mode
        
        ColorTextMain = [0.88 0.90 0.94]; % White-ish
        ColorTextMuted = [0.60 0.65 0.70]; % Grey
        ColorTextDark = [0.10 0.10 0.10]; % Dark text for light buttons

        % Dimensions
        ButtonHeight = 40;
        SpacingSmall = 10;
        SpacingMedium = 20;
        SpacingLarge = 30;
        
        % Fonts
        FontSizeSmall = 10;
        FontSizeNormal = 12;
        FontSizeLarge = 14;
        FontSizeXLarge = 18;
    end
end
