# A4 — LQT Optimal Control — Altitude Hold Autopilot

**Due:** November 19, 2024

## Overview

Designed an altitude hold autopilot for the B747-100 using Linear Quadratic Tracking (LQT), with a fully augmented longitudinal model incorporating elevator actuator and angle-of-attack sensor dynamics.

## Topics

### Augmented State-Space Model
Extended the longitudinal model with:
- Elevator actuator: `δe = (1 / (0.1s + 1)) · ue`
- Angle-of-attack sensor: `αF = (10 / (s + 10)) · α`
- Altitude state: `ḣ = Ue(θ − α)`

Full state: `x = [u, α, q, θ, h, δe, αF]ᵀ`

### Tracking Problem Formulation
Introduced an integral error state `ε = ∫(r − h)` to formulate the altitude tracking problem:
```
ẋ = A′x + B′u + Er
y = C′x + Fr,   z = h
```

### LQT Controller Design
- Designed an LQT controller to track a step altitude command `r = 1000 m`
- Used MATLAB `step()` to evaluate altitude `h` and elevator deflection `δe` responses

### Sensor Comparison
- Replaced direct α measurement with the filtered output αF
- Re-designed the LQT controller and analysed the effect of sensor dynamics on closed-loop performance

## Files

| File | Description |
|------|-------------|
| `A4_2024F.pdf` | Assignment instructions |
| `A4_submission.mlx` | MATLAB Live Script — full solution |
| `A4_submission.pdf` | Exported report |
| `B747_Data.m` | B747-100 aerodynamic dataset |
