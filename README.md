# Integrating Fast-response Capability into Virtual Power Plant Operation for Ancillary Services

[简体中文](README_zh-CN.md)

Cite: Qixing Liu, Ruike Lyu, Zhe Zhai, Yan Shen, Xue Liu, and Hongye Guo*. Integrating Fast-Response Capability into Virtual Power Plant Operation for Ancillary Services. IEEE PowerTech 2025 Conference, Kiel, Germany: IEEE, 2025. (accepted)

This repository contains the model, MATLAB implementation, and example data for the paper. The easiest way to run the included example is the one-command workflow below.

## Quick start

1. Install MATLAB, [YALMIP](https://yalmip.github.io/), and [Gurobi](https://www.gurobi.com/). Gurobi must be licensed and available to MATLAB.
2. Clone or download this repository.
3. In MATLAB, change to the repository folder and run:

   ```matlab
   run_demo
   ```

`run_demo` checks the installation, adds the repository folders to the MATLAB path, runs the ramp-constrained example using the included preprocessed data, and creates:

- `results_basic/result_optimal_bid_ctrl_sep_.mat`
- `results_basic/demo_bids.png`

The optimization can take several minutes. To only check the installation:

```matlab
check_installation
```

To run without creating the figure:

```matlab
run_demo("MakePlot", false)
```

If MATLAB cannot find `run_demo`, first run `setup` from the repository folder:

```matlab
setup
run_demo
```

## Dependencies

- MATLAB with `readtable`, `readmatrix`/Excel support, and `exportgraphics`.
- YALMIP.
- Gurobi and a valid Gurobi license.

The main optimization uses YALMIP with the Gurobi solver. The included `data_prepare/param_day_15.mat` file is sufficient for the quick-start workflow; raw-data preparation is only needed when rebuilding the processed data.

## Overview

Virtual power plants (VPPs) can aggregate distributed energy resources (DERs) to provide ancillary services for power systems, creating new profit opportunities. Ancillary services such as frequency regulation require providers to have sufficient ramping capability to follow rapidly changing control commands. If the ramping capability requirement is overlooked, the VPP's bidding may exceed its capability, reducing its earnings in performance-based markets or risking disqualification. This paper systematically integrates the requirement for ramping capability into the operational framework of VPPs that provide ancillary services. We leverage historical control commands to formulate chance constraints in the bidding model, mandating that the VPP's ramping capability meets the needs of ancillary services with a specified probability.

## Key Scripts and Functions

### Data Preparation

- **data_prepare_main.m**: Main program for data preparation.
- **data_prepare_parameters.m**: Prepares DER parameters.
- **data_prepare_pv_output.m**: Reads PV output data.
- **data_prepare_ramp.m**: Processes ramp rate from historical RegD signals.
- **data_prepare_regd.m**: Reads and processes historical RegD signals.
- **data_prepare_std.m**: Standardizes DER performance parameters.

### Optimal Bidding Control

- **main.m**: Main program for bidding and power control.
- **main_energy.m**: Participates only in the energy market.
- **main_noRR.m**: Does not consider ramp rate constraints.
- **main_seperate_noRR.m**: Each resource participates in the market independently without ramp rate constraints.
- **fastControl_prepare.m**: Prepares parameters for the control algorithm.
- **fastControl_implement.m**: Implements the control algorithm.
- **maxProfit_1.m**: Day-ahead optimal bidding program.
- **maxProfit_t.m**: Real-time optimal bidding program.
- **profitDistribution.m**: Calculates data related to profit distribution.

### Results and Visualization

- **results_basic/**: Stores results in `.mat` format.
- **visualise/**: Contains scripts for visualizing and plotting results.
  - **cal_profit_noRR.m**: Calculates profit without ramp rate constraints.
  - **cal_profit_RR.m**: Calculates profit with ramp rate constraints.

## Advanced workflows

The original scripts remain available for reproducing individual cases:

1. To rebuild the processed parameter file, open `data_prepare` and run `data_prepare_main.m`.
2. To run the main ramp-constrained simulation, open `optimal_bidding_control` and run `main.m`.
3. To run comparison cases, use `main_noRR.m`, `main_energy.m`, `main_seperate.m`, or `main_seperate_noRR.m`.
4. To calculate profits or reproduce paper figures, use the scripts in `visualise`.

The original scripts expect their containing folder to be the current MATLAB folder. For new workflows, prefer `setup` and `run_demo`, which do not depend on the current folder.

## Troubleshooting

- **YALMIP is missing:** add the YALMIP folder to the MATLAB path, then run `check_installation`.
- **Gurobi is missing:** install the MATLAB interface and configure a valid license, then run `check_installation`.
- **Optimization fails:** verify that `gurobi` runs in MATLAB and that the license is valid. The included scripts use the Gurobi solver explicitly.
- **Excel import fails:** install MATLAB's spreadsheet/Excel support or use the included preprocessed `.mat` file and run `run_demo`.

## Contact

For any questions or issues, please contact the authors of the paper.
