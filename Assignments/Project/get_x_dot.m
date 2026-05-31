function [state_dot] = get_x_dot(t, state, input)
%GET_X_DOT Summary of this function goes here
%   Detailed explanation goes here

D = create_D_struct();
C = create_C_struct();
Data = create_Data_struct();
[C, Data] = set_boing_747_100(C, Data); 
D = calc_D_struct(C, D, Data); 

u = state(1);
v = state(2);
w = state(3);

p = state(4);
q = state(5);
r = state(6);

phi = state(7);
theta = state(8);
psi = state(9); 

x = state(10);
y = state(11);
z = state(12); 

delta_e = input(1);
delta_a = input(2);
delta_r = input(3);
delta_p = input(4);

X_stat = - Data.m .* Data.g .* sin(theta); 
Y_stat = 0; 
Z_stat = Data.m * Data.g * cos(theta); 

w_dot = ((Z_stat - Data.m .* Data.g .* cos(Data.theta_e) + D.Z.u .* (u - Data.U_e) + D.Z.w .* w + D.Z.q .* q + D.Z.delta_e .* delta_e)./Data.m + q .* u - p .* v)./(1-D.Z.w_dot ./ Data.m);

X_aero = Data.m .* Data.g .* sin(Data.theta_e) + D.X.u .* (u - Data.U_e) + D.X.w .* w + D.X.delta_e .* delta_e + D.X.delta_p .* delta_p;
Y_aero = D.Y.v .* v + D.Y.delta_r .* delta_r;
Z_aero = - Data.m .* Data.g .* cos(Data.theta_e) + D.Z.u .* (u - Data.U_e) + D.Z.w .* w + D.Z.q .* q + D.Z.w_dot .* w_dot + D.Z.delta_e .* delta_e;

X = X_stat + X_aero; 
Y = Y_stat + Y_aero;
Z = Z_stat + Z_aero;

L = D.L.v .* v + D.L.p .* p + D.L.r .* r + D.L.delta_a .* delta_a + D.L.delta_r .* delta_r;
M = D.M.u .* (u - Data.U_e) + D.M.w .* w + D.M.q .* q + D.M.w_dot .* w_dot + D.M.delta_e .* delta_e;
N = D.N.v .* v + D.N.p .* p + D.N.r .* r + D.N.delta_a .* delta_a + D.N.delta_r .* delta_r;

u_dot = X./Data.m + r .* v - w .* q;
v_dot = Y./Data.m + w .* p - r .* u;

p_dot = (L + N .* Data.I_zx ./ Data.I_zz + q .* r .* (Data.I_yy - Data.I_zz - Data.I_zx.^2 ./ Data.I_zz) + p .* q .* (Data.I_xx-Data.I_yy-Data.I_zz) .* Data.I_zx ./ Data.I_zz) .* (Data.I_zz ./ (Data.I_xx .* Data.I_zz - Data.I_zx.^2));
q_dot = (M + Data.I_zx.*(r.^2 - p.^2) + (Data.I_zz-Data.I_xx) .* p .* r)./Data.I_yy;
r_dot = (N + L .* Data.I_zx ./ Data.I_xx + p .* q .* (Data.I_xx - Data.I_yy - Data.I_zx.^2 ./ Data.I_xx) + q .* r .* (Data.I_zz-Data.I_yy-Data.I_xx) .* Data.I_zx ./ Data.I_xx) .* (Data.I_xx ./ (Data.I_xx .* Data.I_zz - Data.I_zx.^2));

% Equation 1.119 page 34
phi_dot = p + sin(phi) .* tan(theta) .* q + cos(phi) .* tan(theta) .* r;
theta_dot = cos(phi) .* q - sin(phi) .* r;
psi_dot = sin(phi) .* sec(theta) .* q + cos(phi) .* sec(theta) .* r;

% Equation 1.61 page 21
C_EB_1_1 = cos(theta) .* cos(psi); 
C_EB_1_2 = sin(phi) .* sin(theta) .* cos(psi) - cos(phi) .* sin(psi);
C_EB_1_3 = cos(phi) .* sin(theta) .* cos(psi) + sin(phi) .* sin(psi);

C_EB_2_1 = cos(phi) .* sin(psi);
C_EB_2_2 = sin(phi) .* sin(theta) .* sin(psi) + cos(phi) .* cos(psi);
C_EB_2_3 = cos(phi) .* sin(theta) .* sin(psi) - sin(phi) .* cos(psi);

C_EB_3_1 = -sin(theta); 
C_EB_3_2 = sin(phi) .* cos(theta);
C_EB_3_3 = cos(phi) .* cos(theta);

% Equation 1.66 page 22
x_dot = C_EB_1_1 .* u + C_EB_1_2 .* v + C_EB_1_3 .* w;
y_dot = C_EB_2_1 .* u + C_EB_2_2 .* v + C_EB_2_3 .* w;
z_dot = C_EB_3_1 .* u + C_EB_3_2 .* v + C_EB_3_3 .* w;


state_dot = [u_dot, v_dot, w_dot, ...
            p_dot, q_dot, r_dot, ...
            phi_dot, theta_dot, psi_dot, ...
            x_dot, y_dot, z_dot];
end

