%% Hourly prices
close;
diff = 0.1;
load("../data_prepare/param_day_15.mat");

linewidth = 2;

% Actual energy
plot(param.price_e, "-r", 'linewidth', linewidth); hold on;

plot(param.price_reg, "-b", 'linewidth', linewidth);
plot(param.price_res, "-g", 'linewidth', linewidth);

legend('Energy', 'Regulation', '10 Min Spinning Reserve', ...
    'FontSize', 13.5, ...
    'FontName', 'Arial', ...
    'Location', 'NorthOutside', ...
    'Orientation', 'horizontal', ...
    'NumColumns', 3);
set(gca, "YGrid", "on");

% Set figure parameters
x1 = xlabel('Hour', 'FontSize', 13.5, 'FontName', 'Arial'); % Axis title
y1 = ylabel('Market prices ($/MWh)', 'FontSize', 13.5, 'FontName', 'Arial');

%% Axis properties
ax = gca;
ax.XLim = [0, 25];

% Font and size
ax.FontSize = 13.5;

% Set ticks
ax.XTick = [1:24];

% Adjust labels
% ax.XTickLabel =  {'18','19','20','21','22','23','24','1','2','3','4','5','6','7','8','9'};
ax.FontName = 'Arial';

%% Figure size
figureUnits = 'centimeters';
figureWidth = 15;
figureHeight = 10;
set(gcf, 'Units', figureUnits, 'Position', [10 10 figureWidth figureHeight]);

% Remove white margins - use tight layout
set(gcf, 'PaperPositionMode', 'auto');

% Save with tight margins (crops white space automatically)
if exist('exportgraphics', 'file')
    % Use exportgraphics for R2020a+ (automatically crops white space)
    exportgraphics(gcf, 'price.pdf', 'ContentType', 'vector');
else
    % Fallback for older MATLAB versions
    % Get tight inset to calculate paper size
    tightInset = get(gca, 'TightInset');
    % Set paper size based on figure size with minimal margins
    set(gcf, 'PaperUnits', 'centimeters');
    set(gcf, 'PaperSize', [figureWidth figureHeight]);
    % Use auto mode to fit content
    print(gcf, 'price.pdf', '-dpdf', '-r300', '-painters');
end
