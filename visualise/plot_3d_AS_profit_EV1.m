%% 3D visualization of AS profit of EV1 with misreported parameters
close; clc;

% Data from table: AS profit values
% Rows: Reported-to-Actual Cost Ratio (90%, 100%, 110%)
% Columns: Reported-to-Actual Capacity Ratio (90%, 100%, 110%)
profit_data = [
    0.62,  0.58,  0.50;  % Cost 90%
    0.59,  0.65,  0.63;  % Cost 100%
    0.58,  0.64,  0.72   % Cost 110%
];

% Create figure
figure;

% Create 3D bar plot
b = bar3(profit_data);
hold on;

% Set colors for bars
for k = 1:length(b)
    zdata = b(k).ZData;
    b(k).CData = zdata;
    b(k).FaceColor = 'interp';
end

% Set axis labels
xlabel('Reported-to-Actual Capacity (%)', ...
    'FontSize', 13.5, 'FontName', 'Arial');
ylabel('Reported-to-Actual Cost (%)', ...
    'FontSize', 13.5, 'FontName', 'Arial');
zlabel('AS Profit ($)', 'FontSize', 13.5, 'FontName', 'Arial');


% Set axis properties
ax = gca;
ax.FontSize = 13.5;
ax.FontName = 'Arial';
ax.XTickLabel = {'90%', '100%', '110%'};
ax.YTickLabel = {'90%', '100%', '110%'};

% Add colorbar
c = colorbar;
c.Label.String = 'AS Profit ($)';
c.Label.FontSize = 13.5;
c.Label.FontName = 'Arial';

% Set grid
grid on;
box on;

% Set view angle
view(45, 30);

% Add value labels on bars
for i = 1:size(profit_data, 1)
    for j = 1:size(profit_data, 2)
        text(j, i, profit_data(i, j) + 0.02, ...
            sprintf('%.2f', profit_data(i, j)), ...
            'HorizontalAlignment', 'center', ...
            'VerticalAlignment', 'bottom', ...
            'FontSize', 10, ...
            'FontName', 'Arial', ...
            'FontWeight', 'bold');
    end
end

% Set figure size
figureUnits = 'centimeters';
figureWidth = 16;
figureHeight = 12;
set(gcf, 'Units', figureUnits, 'Position', [10 10 figureWidth figureHeight]);

% Minimize white margins - set loose inset to zero to remove extra spacing
ax.LooseInset = [0, 0, 0, 0];

% Refresh to ensure all elements are drawn
drawnow;

% Save figure with automatic white space removal
% exportgraphics automatically crops white space around the figure content
if exist('exportgraphics', 'file')
    % Use exportgraphics (R2020a+) - automatically removes white space
    exportgraphics(gcf, 'AS_profit_EV1_3D.pdf', 'ContentType', 'vector');
else
    % Fallback for older MATLAB versions
    % Use tight layout by adjusting paper position
    set(gcf, 'PaperPositionMode', 'auto');
    set(gcf, 'PaperUnits', figureUnits);
    
    % Calculate tight bounds
    tightInset = ax.TightInset;
    % Adjust axes position to minimize margins
    ax.OuterPosition = [0, 0, 1, 1];
    ax.Position = [tightInset(1), tightInset(2), ...
        1 - tightInset(1) - tightInset(3), ...
        1 - tightInset(2) - tightInset(4)];
    
    drawnow;
    
    % Get figure position and set paper accordingly
    figPos = get(gcf, 'Position');
    set(gcf, 'PaperSize', [figPos(3), figPos(4)]);
    set(gcf, 'PaperPosition', [0, 0, figPos(3), figPos(4)]);
    print(gcf, 'AS_profit_EV1_3D.pdf', '-dpdf', '-r300', '-painters');
end

fprintf('3D bar chart visualization complete.\n');
fprintf('Figure saved as: AS_profit_EV1_3D.pdf\n');

