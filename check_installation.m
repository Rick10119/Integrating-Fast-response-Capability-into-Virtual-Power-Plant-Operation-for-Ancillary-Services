function report = check_installation(varargin)
%CHECK_INSTALLATION Check prerequisites for the included MATLAB example.
%
% Usage:
%   report = check_installation
%   report = check_installation("RequireSolver", false)

parser = inputParser;
addParameter(parser, "RequireSolver", true, @(value) islogical(value) || isnumeric(value));
parse(parser, varargin{:});
requireSolver = logical(parser.Results.RequireSolver);

root = setup();
report = struct();
report.root = root;
report.matlabVersion = version;
report.hasYalmip = exist("sdpsettings", "file") ~= 0;
report.hasGurobi = exist("gurobi", "file") ~= 0 || ...
    exist("gurobi_setup", "file") ~= 0;
report.hasPreprocessedData = isfile(fullfile(root, "data_prepare", "param_day_15.mat"));
report.hasInputData = all([
    isfile(fullfile(root, "data_prepare", "07 2020.xlsx"))
    isfile(fullfile(root, "data_prepare", "20240413damasp.csv"))
    isfile(fullfile(root, "data_prepare", "20240413damlbmp_zone.csv"))
    isfile(fullfile(root, "data_prepare", "20240413rtasp.csv"))
    isfile(fullfile(root, "data_prepare", "EV_arrive_leave.xlsx"))
    ]);

fprintf("Repository: %s\n", root);
fprintf("MATLAB: %s\n", report.matlabVersion);
printStatus("YALMIP", report.hasYalmip);
printStatus("Gurobi", report.hasGurobi);
printStatus("Included preprocessed data", report.hasPreprocessedData);
printStatus("Raw input data", report.hasInputData);

missing = strings(0, 1);
if ~report.hasYalmip
    missing(end + 1) = "YALMIP";
end
if requireSolver && ~report.hasGurobi
    missing(end + 1) = "Gurobi";
end
if ~report.hasPreprocessedData
    missing(end + 1) = "data_prepare/param_day_15.mat";
end

if ~isempty(missing)
    error("VPP:MissingInstallation", ...
        "Missing required components: %s. See README.md for installation instructions.", ...
        strjoin(missing, ", "));
end

fprintf("Installation check passed.\n");
end

function printStatus(label, isAvailable)
if isAvailable
    fprintf("[OK]   %s\n", label);
else
    fprintf("[MISS] %s\n", label);
end
end
