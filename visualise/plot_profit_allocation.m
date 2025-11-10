%% Profit allocation comparison using stacked bar chart
close; clc;

% Data from table: ES, EV, TCL for each method
% Shapley value: ES=25.5, EV=22.9, TCL=59.6
% VCG method: ES=32.3, EV=19.5, TCL=54.7
% Proposed: ES=36.4, EV=17.5, TCL=52.6

data = [
    25.5, 22.9, 58.1;  % Shapley value
    32.3, 19.5, 54.7;  % VCG method
    36.4, 17.5, 52.6   % Proposed
];

% Method labels
methodLabels = {'Shapley', 'VCG', 'Ours'};

% To add more space before the first (Shapley) bar, 
% we insert a NaN row to the data and a blank label
data_with_gap = [NaN, NaN, NaN; data];
methodLabels_with_gap = {'', 'Shapley', 'VCG', 'Ours'};

% Create stacked bar chart
figure;
h = bar(data, 'stacked', 'BarWidth', 0.5);  % Smaller BarWidth = wider spacing
hold on;

% Set colors for each segment (ES, EV, TCL)
colors = [
    0.2, 0.6, 0.8;  % Blue for ES
    0.8, 0.4, 0.2;  % Orange for EV
    0.4, 0.8, 0.4   % Green for TCL
];

for i = 1:length(h)
    set(h(i), 'FaceColor', colors(i, :));
end

% Add text labels on each segment
numMethods = size(data, 1);
numSegments = size(data, 2);
cumulativeHeight = zeros(numMethods, 1);

% Text colors: use white for darker segments, black for lighter segments
textColors = {'black', 'black', 'black'};  % All segments are dark enough for white text

for seg = 1:numSegments
    for meth = 1:numMethods
        % Calculate the position for text (middle of each segment)
        segmentHeight = data(meth, seg);
        yPosition = cumulativeHeight(meth) + segmentHeight / 2;
        xPosition = meth;
        
        % Format number to one decimal place
        labelText = sprintf('%.1f', segmentHeight);
        
        % Add text label on each segment
        text(xPosition, yPosition, labelText, ...
            'HorizontalAlignment', 'center', ...
            'VerticalAlignment', 'middle', ...
            'FontSize', 11, ...
            'FontName', 'Arial', ...
            'FontWeight', 'bold', ...
            'Color', textColors{seg});
        
        % Update cumulative height for next segment
        cumulativeHeight(meth) = cumulativeHeight(meth) + segmentHeight;
    end
end

% Set x-axis labels
set(gca, 'XTickLabel', methodLabels);
set(gca, 'XTick', 1:length(methodLabels));

% Add legend
legend('ES', 'EV', 'TCL', ...
    'FontSize', 12, ...
    'FontName', 'Arial', ...
    'Location', 'best');

% Set grid
set(gca, 'YGrid', 'on');

% Set axis labels
xlabel('Method', 'FontSize', 13.5, 'FontName', 'Arial');
ylabel('Profit Allocation ($)', 'FontSize', 13.5, 'FontName', 'Arial');

% Figure size
figureUnits = 'centimeters';
figureWidth = 14;
figureHeight = 10;
set(gcf, 'Units', figureUnits, 'Position', [10 10 figureWidth figureHeight]);

% Axis properties
ax = gca;
ax.FontSize = 13.5;
ax.FontName = 'Arial';

% Rotate x-axis labels if needed
set(gca, 'XTickLabelRotation', 0);

% Set paper size for PDF export
set(gcf, 'PaperSize', [figureWidth, figureHeight]);

% figure size
set(gcf, 'Position', [10 10 figureWidth figureHeight]);
% Save figure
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
    exportgraphics(gcf, 'profit_allocation.pdf', 'ContentType', 'vector');
else
    % Fallback for older MATLAB versions
    % Get tight inset to calculate paper size
    tightInset = get(gca, 'TightInset');
    % Set paper size based on figure size with minimal margins
    set(gcf, 'PaperUnits', 'centimeters');
    set(gcf, 'PaperSize', [figureWidth figureHeight]);
    % Use auto mode to fit content
    print(gcf, 'profit_allocation.pdf', '-dpdf', '-r300', '-painters');
end
