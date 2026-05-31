# A1 — 6-DOF Equations of Motion

**Due:** October 1, 2024

## Overview

Developed MATLAB programs from first principles to model the full nonlinear flight dynamics of a generic aircraft, laying the foundation for the B747-100 models used in subsequent assignments.

## Topics

1. **Aerodynamic & Control Derivatives** — computed longitudinal and lateral stability derivatives from a table of dimensionless aerodynamic coefficients (Cx, Cz, Cm, Cy, Cl, Cn) at a given trim condition (speed Ue, altitude ρ).

2. **Nonlinear Equations of Motion** — represented the 6-DOF flight dynamics in state-space form:
   ```
   ẋ = f(x, u)
   x = [u, v, w, p, q, r]ᵀ    (body-frame velocities & angular rates)
   u = [δe, δp, δa, δr]ᵀ      (elevator, throttle, aileron, rudder)
   ```

3. **Inertial Velocity Computation** — computed Earth-frame velocity `vE = [ẋE, ẏE, żE]` from body-frame motion variables using the rotation matrix.

## Files

| File | Description |
|------|-------------|
| `A1_2024F.pdf` | Assignment instructions |
| `Assignment_1.mlx` | MATLAB Live Script — full solution |
| `Assignment_1.pdf` | Exported report |
