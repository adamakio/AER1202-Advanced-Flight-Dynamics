# AER1202 — Advanced Flight Dynamics

**University of Toronto | MEng Aerospace Science & Engineering | Fall 2024**

Graduate course covering the modelling, analysis, and control of fixed-wing aircraft dynamics. The Boeing 747-100 serves as the primary case study throughout, with work progressing from first-principles aerodynamic modelling through classical, modern, and optimal control design, culminating in a full nonlinear flight simulation project.

---

## Assignments

| Folder | Topic | Key Methods |
|--------|-------|-------------|
| [A1](Assignments/A1/) | 6-DOF Equations of Motion | Aerodynamic derivatives, nonlinear EOM |
| [A2](Assignments/A2/) | Classical Control Design | Lead compensator, PID, Simulink |
| [A3](Assignments/A3/) | State Feedback & Eigenstructure Design | Pole placement, eigenstructure assignment |
| [A4](Assignments/A4/) | Optimal Control — Altitude Hold Autopilot | LQT, augmented state-space |
| [A5](Assignments/A5/) | Observer-Based Velocity Tracking | Luenberger observer, wind disturbance |

## Project

[Full nonlinear B747-100 flight control system](Project/) — linear controllers (lead compensator + PID) designed on a linearized model and validated on a nonlinear Simulink simulation, with robustness analysis.

---

## Skills Demonstrated

- Aircraft state-space modelling (longitudinal & lateral dynamics, short-period & phugoid modes)
- Classical frequency-domain control design (Bode, lead/lag compensation)
- Modern control: pole placement, eigenstructure assignment, LQR/LQT optimal control
- Observer design (Luenberger), output feedback
- Actuator & sensor dynamics augmentation
- Nonlinear simulation and robustness analysis in Simulink

## Tools

- MATLAB / Simulink
- Boeing 747-100 aerodynamic dataset (Stevens, Lewis & Johnson — *Aircraft Control and Simulation*)
