# 将快速响应能力融入辅助服务的虚拟电厂运行

英文版：[README.md](README.md)

引用：Qixing Liu, Ruike Lyu, Zhe Zhai, Yan Shen, Xue Liu, and Hongye Guo*. *Integrating Fast-Response Capability into Virtual Power Plant Operation for Ancillary Services*. IEEE PowerTech 2025 Conference, Kiel, Germany: IEEE, 2025.（已接收）

本仓库包含论文中的模型、MATLAB 实现代码和示例数据。对于首次使用，推荐通过下面的一条命令运行示例。

## 快速开始

1. 安装 MATLAB、[YALMIP](https://yalmip.github.io/) 和 [Gurobi](https://www.gurobi.com/)。Gurobi 必须已完成许可配置，并且能够被 MATLAB 调用。
2. 克隆或下载本仓库。
3. 在 MATLAB 中切换到仓库根目录，然后运行：

   ```matlab
   run_demo
   ```

`run_demo` 会检查安装环境，将仓库目录加入 MATLAB 路径，使用仓库中已处理的数据运行考虑爬坡约束的示例，并生成：

- `results_basic/result_optimal_bid_ctrl_sep_.mat`
- `results_basic/demo_bids.png`

优化过程可能需要几分钟。若只希望检查安装环境，请运行：

```matlab
check_installation
```

如果不需要生成图像，可以运行：

```matlab
run_demo("MakePlot", false)
```

如果 MATLAB 找不到 `run_demo`，请先在仓库根目录运行：

```matlab
setup
run_demo
```

## 依赖环境

- MATLAB，需支持 `readtable`、Excel 数据读取以及 `exportgraphics`。
- YALMIP。
- Gurobi 和有效的 Gurobi 许可证。

主要优化模型通过 YALMIP 调用 Gurobi 求解器。快速开始流程使用仓库中已有的 `data_prepare/param_day_15.mat`，只有在重新处理原始数据时才需要执行数据准备流程。

## 项目简介

虚拟电厂（VPP）可以聚合分布式能源资源（DER），参与电力系统辅助服务市场，从而获得额外收益。调频等辅助服务要求服务提供方具备足够的爬坡能力，以跟随快速变化的控制信号。如果忽略爬坡能力要求，虚拟电厂的投标量可能超过其实际能力，导致基于性能的市场收益下降，甚至被取消资格。

本文将爬坡能力要求系统地融入提供辅助服务的虚拟电厂运行框架中。模型利用历史控制信号构造机会约束，并要求虚拟电厂以指定概率满足辅助服务所需的爬坡能力。

## 主要脚本和函数

### 数据准备

- **data_prepare_main.m**：数据准备主程序。
- **data_prepare_parameters.m**：准备各类分布式能源资源参数。
- **data_prepare_pv_output.m**：读取并处理光伏输出数据。
- **data_prepare_ramp.m**：根据历史 RegD 信号处理爬坡速率。
- **data_prepare_regd.m**：读取并处理历史 RegD 信号。
- **data_prepare_std.m**：标准化各类资源的运行参数。

### 最优投标与控制

- **main.m**：投标和功率控制主程序。
- **main_energy.m**：仅参与能量市场。
- **main_noRR.m**：不考虑爬坡速率约束。
- **main_seperate_noRR.m**：各类资源独立参与市场，且不考虑爬坡速率约束。
- **fastControl_prepare.m**：准备快速控制算法所需参数。
- **fastControl_implement.m**：执行快速控制算法。
- **maxProfit_1.m**：日前最优投标程序。
- **maxProfit_t.m**：实时最优投标程序。
- **profitDistribution.m**：计算收益分配数据。

### 结果与可视化

- **results_basic/**：保存 `.mat` 格式的结果文件。
- **visualise/**：包含结果可视化和分析脚本。
  - **cal_profit_noRR.m**：计算不考虑爬坡约束时的收益。
  - **cal_profit_RR.m**：计算考虑爬坡约束时的收益。

## 高级工作流

原始脚本仍然可用于复现不同实验：

1. 如需重新生成处理后的参数文件，进入 `data_prepare` 文件夹并运行 `data_prepare_main.m`。
2. 如需运行考虑爬坡约束的主模拟，进入 `optimal_bidding_control` 文件夹并运行 `main.m`。
3. 如需运行对比实验，可使用 `main_noRR.m`、`main_energy.m`、`main_seperate.m` 或 `main_seperate_noRR.m`。
4. 如需计算收益或复现论文图表，可使用 `visualise` 文件夹中的脚本。

原始脚本要求其所在文件夹为 MATLAB 当前文件夹。对于新的运行流程，建议使用 `setup` 和 `run_demo`，因为它们不依赖用户当前所在的文件夹。

## 常见问题

- **缺少 YALMIP：** 将 YALMIP 文件夹加入 MATLAB 路径，然后运行 `check_installation`。
- **缺少 Gurobi：** 安装 Gurobi 的 MATLAB 接口并配置有效许可证，然后运行 `check_installation`。
- **优化失败：** 确认 MATLAB 中可以调用 `gurobi`，并确认 Gurobi 许可证有效。本项目脚本默认显式使用 Gurobi 求解器。
- **Excel 数据读取失败：** 安装 MATLAB 的电子表格/Excel 支持，或者直接使用仓库中已处理的 `.mat` 文件运行 `run_demo`。

## 联系方式

如有问题，请联系论文作者。
