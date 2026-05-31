# A3 — State Feedback & Eigenstructure Design

**Due:** November 5, 2024

## Overview

Designed state feedback and eigenstructure-based controllers for the B747-100 longitudinal dynamics, first using a short-period reduced model, then the full augmented system with actuator dynamics.

## Topics

### Part 1 — Short-Period Pole Placement
- Built the short-period approximation model: `x = [w, q]ᵀ`, input `u = δe`
- Analysed open-loop eigenvalues and stability characteristics
- Applied **state feedback pole placement** to achieve closed-loop poles at `−3 ± 0.2j`
- Studied the effect of pole location on transient response (settling time, overshoot)

### Part 2 — Eigenstructure Design (Augmented Model)
- Constructed the augmented longitudinal model with actuator dynamics:
  ```
  δe = (1 / (0.1s + 1)) · ue
  δp = (1 / (3.5s + 1)) · up
  x = [u, w, q, θ, δe, δp]ᵀ,   y = [q, nz, δe, δp]ᵀ
  ```
- **State feedback eigenstructure design** — placed poles at:
  - Short-period: `−6 ± 4j`
  - Phugoid: `−0.5 ± 0.1j`
  - Elevator actuator: `−5`
  - Throttle actuator: `−2`
- **Output feedback eigenstructure design** — same target poles; compared achievable eigenvectors vs. state feedback case

## Files

| File | Description |
|------|-------------|
| `A3_2024F.pdf` | Assignment instructions |
| `A3_Submission.mlx` | MATLAB Live Script — full solution |
| `A3_Submission.pdf` | Exported report |
| `B747_Data.m` | B747-100 aerodynamic dataset |
