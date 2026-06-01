# A5 — Observer-Based Velocity Tracking with Wind Disturbance

**Due:** December 3, 2024

## Overview

Designed a Luenberger state observer and velocity tracking controller for the B747-100 longitudinal model, with a Dryden wind disturbance model augmented into the state-space system.

## Topics

### Tracking System Formulation
Built the augmented longitudinal model with throttle actuator and integral tracking state:
```
x = [u, α, q, θ, δp, ε]ᵀ
ε = ∫(r − u)     (integral of speed tracking error)
δp = (1 / (3.5s + 1)) · up
```

### Wind Disturbance Augmentation
Incorporated a Dryden turbulence wind model:
```
ẋw = Aw·xw + Bw·uw
wg = Cw·xw
```
Augmented the tracking system with `xw` to account for gust disturbance `wg` acting on the longitudinal dynamics.

### Luenberger Observer Design
Designed an observer `L` such that the state estimate x̂ converges to the true state:
```
x̂̇ = (Aaug − L·Caug)·x̂ + Baug·u + L·y
```
Observer poles placed to ensure estimation error decay faster than the closed-loop dynamics.

### Velocity Tracking Controller
Designed a tracking controller to command a speed increase of `Δu = 10 m/s`, and verified closed-loop performance with the observer in the loop. Compared actual vs. estimated states for `u` and `α`.

## Files

| File | Description |
|------|-------------|
| `A5_2024F.pdf` | Assignment instructions |
| `A5_submission.mlx` | MATLAB Live Script — full solution |
| `A5_submission.pdf` | Exported report |
| `B747_Data.m` | B747-100 aerodynamic dataset |
