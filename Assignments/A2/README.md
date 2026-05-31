# A2 — Classical Control Design

**Due:** October 15, 2024

## Overview

Built linearized longitudinal and lateral state-space models of the B747-100 and designed classical controllers for pitch attitude and speed regulation using Simulink.

## Topics

1. **State-Space Models** — constructed the longitudinal and lateral dynamics matrices:
   ```
   ẋ = Along·x + Blong·u    (longitudinal)
   ẋ = Alatr·x  + Blatr·u  (lateral)
   ```
   Verified eigenvalues, short-period approximation, and Dutch-roll approximation poles.

2. **Lead Compensator — Pitch Attitude Control** — designed Ce (elevator δe) using frequency-domain methods to meet: overshoot < 20%, steady-state error < 10%.

3. **PID Controller — Speed Control** — designed Cp (throttle δp) using PID tuning to meet the same specifications.

Both controllers were implemented and validated in Simulink.

## Files

| File | Description |
|------|-------------|
| `A2_2024F.pdf` | Assignment instructions |
| `A2_submission.mlx` | MATLAB Live Script — modelling & controller design |
| `A2_submission.pdf` | Exported report |
| `B747_Data.m` | B747-100 aerodynamic dataset |
| `Lead_Compensator_Pitch_Control.slx` | Simulink model — pitch attitude lead compensator |
| `PID_Speed_Control.slx` | Simulink model — speed PID controller |
