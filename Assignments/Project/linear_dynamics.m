%% AER1202: Advanced Flight Dynamics
% Project Linear EOM
% Zouhair Adam Hamaimou (1004891986)

% Define symbolic variables
syms X Y Z L M N % Forces and moments in body frame
syms u v w p q r % Linear and angular velocities in body frame
syms u_dot v_dot w_dot p_dot q_dot r_dot % Linear and angular accelerations in body frame
syms theta phi theta_dot phi_dot % Euler angles and their derivatives
syms I_xx I_yy I_xz I_zz % Moment of inertia
syms m g % Mass and acceleration due to gravity

% We will choose a steady flight condition as the equilibrium state for the aircraft dynamic equations:

syms U_e Theta_e % Non zero Equilibrium state symbolic variables
syms Delta_X Delta_Y Delta_Z Delta_L Delta_M Delta_N % Forces and moment deviations in equilibrium frame
syms Delta_u Delta_v Delta_w Delta_p Delta_q Delta_r % Linear and angular velocity deviations in equilibrium frame
syms Delta_u_dot Delta_v_dot Delta_w_dot Delta_p_dot Delta_q_dot Delta_r_dot % Linear and angular acceleration deviations in equilibrium frame
syms Delta_theta Delta_phi Delta_theta_dot Delta_phi_dot % Euler angle deviations and their derivatives

longitudinal_eqns_of_motion = [
    Delta_X - m*g* Delta_theta * cos(Theta_e) == m * Delta_u_dot;
    Delta_Z - m*g* Delta_theta * sin(Theta_e) == m * (Delta_w_dot - U_e * Delta_q);
    Delta_M == I_yy * Delta_q_dot;
    Delta_theta_dot == Delta_q
    ];

% Longitudinal aerodynamic derviatives
syms X_u Z_u M_u X_udot Z_udot M_udot
syms X_w Z_w M_w X_wdot Z_wdot M_wdot
syms X_q Z_q M_q X_qdot Z_qdot M_qdot
syms X_delta_e Z_delta_e M_delta_e
syms X_delta_p Z_delta_p M_delta_p

% Assuming the aerodynamic rate derivatives are 0 except for Z_wdot and
% M_wdot for the [B747-100] case (see B747_Data.m)
X_udot = 0; Z_udot = 0; M_udot = 0;
X_qdot = 0; Z_qdot = 0; M_qdot = 0;
X_wdot = 0;

syms delta_e delta_p % Longitudinal control inputs

% Aerodynamic derivatives for the state variables
State_derivatives = [
    X_u, X_w, X_q, X_udot, X_wdot, X_qdot;
    Z_u, Z_w, Z_q, Z_udot, Z_wdot, Z_qdot;
    M_u, M_w, M_q, M_udot, M_wdot, M_qdot
    ];

% Aerodynamic derivatives for the control inputs
Control_derivatives = [
    X_delta_e, X_delta_p;
    Z_delta_e, Z_delta_p;
    M_delta_e, M_delta_p
    ];

State_vector = [Delta_u; Delta_w; Delta_q; Delta_u_dot; Delta_w_dot; Delta_q_dot];
Control_vector = [delta_e; delta_p];

% Longitudinal applied forces and moments
longitudinal_forces_and_moments = State_derivatives * State_vector + Control_derivatives * Control_vector;

longitudinal_eqns_of_motion = [
    subs(longitudinal_eqns_of_motion(1), Delta_X, longitudinal_forces_and_moments(1));
    subs(longitudinal_eqns_of_motion(2), Delta_Z, longitudinal_forces_and_moments(2));
    subs(longitudinal_eqns_of_motion(3), Delta_M, longitudinal_forces_and_moments(3));
    Delta_theta_dot == Delta_q
    ];

syms_to_replace = [Delta_u, Delta_w, Delta_q, Delta_theta, Delta_u_dot, Delta_w_dot, Delta_q_dot, Delta_theta_dot];
replacement = [u, w, q, theta, u_dot, w_dot, q_dot, theta_dot];
longitudinal_eqns_of_motion = subs(longitudinal_eqns_of_motion, syms_to_replace, replacement);

% First reorganize into the form: C*x_dot - c = 0
x_long_dot = [u_dot; w_dot; q_dot; theta_dot];
[C_long, c_long] = equationsToMatrix(longitudinal_eqns_of_motion, x_long_dot);
% Then reorganize b into the form c = D*x - d
x_long = [u; w; q; theta];
[D_long, d_long] = equationsToMatrix(c_long, x_long);
% Then reorganize d into the form d = D*u
u_long = [delta_e; delta_p];
E_long = equationsToMatrix(d_long, u_long);

% Now our equation has the form: C*x_dot - D*x + E*u = 0
A_long = C_long \ D_long;
B_long = - C_long \ E_long;

% Lateral Model of [B747-100]

lateral_eqns_of_motion = [
    Delta_Y + m*g* cos(Theta_e) * Delta_phi - m * U_e * Delta_r == m * Delta_v_dot;
    Delta_L == I_xx * Delta_p_dot - I_xz * Delta_r_dot;
    Delta_N == I_zz * Delta_r_dot - I_xz * Delta_p_dot;
    Delta_phi_dot == Delta_p + tan(Theta_e) * Delta_r
    ];

% Lateral aerodynamic derviatives
syms Y_v L_v N_v Y_vdot L_vdot N_vdot
syms Y_p L_p N_p Y_pdot L_pdot N_pdot
syms Y_r L_r N_r Y_rdot L_rdot N_rdot
syms Y_delta_a L_delta_a N_delta_a
syms Y_delta_r L_delta_r N_delta_r

% We treat the rate derivatives as 0 for the lateral motion for [B747-100] (see B747_Data.m)
Y_vdot = 0; L_vdot = 0; N_vdot = 0;
Y_pdot = 0; L_pdot = 0; N_pdot = 0;
Y_rdot = 0; L_rdot = 0; N_rdot = 0;
% and the control inputs:
syms delta_a delta_r % Lateral control inputs

% Aerodynamic derivatives for the state variables
State_derivatives = [
    Y_v, Y_p, Y_r, Y_vdot, Y_pdot, Y_rdot;
    L_v, L_p, L_r, L_vdot, L_pdot, L_rdot;
    N_v, N_p, N_r, N_vdot, N_pdot, N_rdot
    ];

% Aerodynamic derivatives for the control inputs
Control_derivatives = [
    Y_delta_a, Y_delta_r;
    L_delta_a, L_delta_r;
    N_delta_a, N_delta_r
    ];

State_vector = [Delta_v; Delta_p; Delta_r; Delta_v_dot; Delta_p_dot; Delta_r_dot];
Control_vector = [delta_a; delta_r];

% Lateral applied forces and moments
lateral_forces_and_moments = State_derivatives * State_vector + Control_derivatives * Control_vector;

% The new lateral equations with the aerodynamic derivatives are:
lateral_eqns_of_motion = [
    subs(lateral_eqns_of_motion(1), Delta_Y, lateral_forces_and_moments(1));
    subs(lateral_eqns_of_motion(2), Delta_L, lateral_forces_and_moments(2));
    subs(lateral_eqns_of_motion(3), Delta_N, lateral_forces_and_moments(3));
    lateral_eqns_of_motion(4)
    ];

syms_to_replace = [Delta_v, Delta_p, Delta_r, Delta_phi, Delta_v_dot, Delta_p_dot, Delta_r_dot, Delta_phi_dot];
replacement = [v, p, r, phi, v_dot, p_dot, r_dot, phi_dot];
lateral_eqns_of_motion = subs(lateral_eqns_of_motion, syms_to_replace, replacement);

% First reorganize into the form: C*x_dot - c = 0
x_latr_dot = [v_dot; p_dot; r_dot; phi_dot];
[C_latr, c_latr] = equationsToMatrix(lateral_eqns_of_motion, x_latr_dot);
% Then reorganize b into the form c = D*x - d
x_latr = [v; p; r; phi];
[D_latr, d_latr] = equationsToMatrix(c_latr, x_latr);
% Then reorganize d into the form d = D*u
u_latr = [delta_a; delta_r];
E_latr = equationsToMatrix(d_latr, u_latr);

% Now our equation has the form: C*x_dot - D*x + E*u = 0
A_latr = C_latr \ D_latr;
B_latr = - C_latr \ E_latr;

% Now, let's load the data for [B747-100] and evaluate the longitudinal and lateral matrices for this specific case:
run('B747_Data.m');
A_long_eval = double(subs(A_long))
B_long_eval = double(subs(B_long))
A_latr_eval = double(subs(A_latr))
B_latr_eval = double(subs(B_latr))