# Project — B747-100 Full Nonlinear Flight Control System

## Overview

Designed, implemented, and validated a complete flight control system for the Boeing 747-100, integrating the classical controllers developed throughout the course into a full nonlinear Simulink simulation. The project covers the end-to-end workflow: linear controller design on a linearized plant, nonlinear validation via an S-function model, and robustness analysis under parametric uncertainty.

## Controllers

### Pitch Attitude Control — Lead Compensator
- Designed via frequency-domain (Bode) methods on the linearized longitudinal model
- Target: overshoot < 20%, steady-state error < 10%
- Implemented in `Lead_Compensator_Pitch_Control.slx`

### Speed Control — PID Controller
- Tuned for the throttle channel (δp)
- Same performance specifications as pitch control
- Implemented in `PID_Speed_Control.slx`

## Nonlinear Validation

Both controllers were transferred from the linear design environment into a full nonlinear B747-100 Simulink simulation built around `B747SFUN.m` (a MATLAB S-function encoding the full nonlinear equations of motion). Responses were compared between the linear and nonlinear plants to assess controller validity.

## Robustness Analysis

Conducted robustness analysis on the closed-loop system:
- Bode plots (open-loop, compensated)
- Gain and phase margins
- Parametric uncertainty in plant coefficients
- Compared linear vs. nonlinear step responses for altitude and speed

## Files

| File | Description |
|------|-------------|
| `project_description2024F.pdf` | Project instructions |
| `AER1202_Project_ZouhairAdamHamaimou.mlx` | MATLAB Live Script — full design & analysis |
| `AER_1202_Report_ZouhairHamaimou.pdf` | Final written report (LaTeX) |
| `AER_1202_Report_ZouhairHamaimou.tex` | LaTeX source |
| `B747SFUN.m` | B747-100 nonlinear S-function |
| `B747_Data.m` | B747-100 aerodynamic dataset |
| `Lead_Compensator_Pitch_Control.slx` | Simulink — pitch attitude lead compensator |
| `PID_Speed_Control.slx` | Simulink — speed PID controller |
| `b747nonlin.slx` | Simulink — nonlinear B747 closed-loop simulation |
| `b747nonlin_robustness.slx` | Simulink — robustness analysis simulation |
| `linear_dynamics.m` | Linearized plant construction |
| `set_boing_747_100.m` | Trim condition setup (SI units) |
| `calc_D_struct.m` / `create_*.m` | Aerodynamic data structure helpers |
| `get_x_dot.m` | State derivative evaluation |
| `*.png` | Result plots (step responses, Bode diagrams) |
