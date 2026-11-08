function outputFile = run_demo(varargin)
%RUN_DEMO Run the included ramp-constrained VPP example.
%
% This is the recommended entry point for a first run:
%   run_demo
%
% The example uses the included preprocessed data for day 15 and writes
% the optimization result and a summary figure to results_basic/.

parser = inputParser;
addParameter(parser, "MakePlot", true, @(value) islogical(value) || isnumeric(value));
parse(parser, varargin{:});
makePlot = logical(parser.Results.MakePlot);

root = setup();
check_installation("RequireSolver", true);

outputDirectory = fullfile(root, "results_basic");
if ~isfolder(outputDirectory)
    mkdir(outputDirectory);
end

fprintf("\nRunning the ramp-constrained example...\n");
fprintf("This optimization may take several minutes with Gurobi.\n");

oldDirectory = pwd;
cleanup = onCleanup(@() cd(oldDirectory)); %#ok<NASGU>
cd(fullfile(root, "optimal_bidding_control"));
run("main.m");

outputFile = fullfile(outputDirectory, "result_optimal_bid_ctrl_sep_.mat");
if ~isfile(outputFile)
    error("VPP:MissingOutput", ...
        "The example finished without creating %s.", outputFile);
end

if makePlot
    data = load(outputFile, "result");
    figure("Name", "VPP demonstration results", "Color", "white");
    plot(data.result.Bid_p_rev, "LineWidth", 1.2);
    hold on;
    plot(data.result.Bid_reg_rev, "LineWidth", 1.2);
    plot(data.result.Bid_res_rev, "LineWidth", 1.2);
    grid on;
    xlabel("Hour");
    ylabel("Bid capacity (MW)");
    title("Ramp-constrained VPP bids");
    legend("Energy", "Regulation", "Reserve", "Location", "best");
    figureFile = fullfile(outputDirectory, "demo_bids.png");
    exportgraphics(gcf, figureFile, "Resolution", 150);
    fprintf("Figure: %s\n", figureFile);
end

fprintf("Result: %s\n", outputFile);
fprintf("Demo completed successfully.\n");
end
