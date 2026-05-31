%% Global constants
RE =  6371*10^3; %m earth radius
ft2m = 0.3048;
g0 = 9.80665;%m/s^2 % Gravity acceleration at sea level
%% B747-100 Constants
W = 2.83176 * 10^6; %Weight(N)
Cruise_altitude = 35105*ft2m; % m Cruise altitude  ft
g_C = g0.*(RE./(RE+Cruise_altitude)).^2; % Cruise gravity acceleration(m/s^2) at 35,105 ft 
g = g_C;
m = W/g0; 
I_xx = 0.247 * 10^8; %(kg m^2)
I_yy = 0.449 * 10^8; %(kg m^2)
I_xz = -0.212 * 10^7; %(kg m^2)
I_zz = 0.673e+8;%(kg m^2)
U_e = 235.9; %(m/s)
Theta_e = 0;
C_L_e = 0.654;
C_D_e = 0.0430;
Ip_xx = I_zz/(I_xx*I_zz-I_xz^2);
Ip_zz = I_xx/(I_xx*I_zz-I_xz^2);
Ip_xz = I_xz/(I_xx*I_zz-I_xz^2);

%% The longitudinal aerodynamic and control derivative terms
X_u = -1.982 * 10^3; X_w = 4.025 * 10^3; X_q = 0;
X_wdot = 0; X_delta_e = -16.5299; X_delta_p = 8.4953 * 10^5;

Z_u = -2.595 * 10^4; Z_w = -9.030 * 10^4; Z_q = -4.524 * 10^5;
Z_wdot = 1.909 * 10^3; Z_delta_e = -1.5794 * 10^6; Z_delta_p = 0;

M_u = 1.593 * 10^4; M_w =-1.563 * 10^5; M_q = -1.521 * 10^7;
M_wdot =-1.702 * 10^4; M_delta_e = -5.204 * 10^7; M_delta_p = 0;

%% The lateral aerodynamic and control derivative terms
Y_v = -1.6097 * 10^4; Y_p = 0; Y_r = 0; 
Y_delta_a = 0;Y_delta_r = 4.962 *10^5;

L_v = -3.062* 10^5; L_p =-1.076 * 10^7 ; L_r = 9.925 * 10^6; 
L_delta_a = -3.532*10^6 ;L_delta_r = 1.801 *10^6;

N_v = 2.131 * 10^5; N_p = -1.33 * 10^6 ; N_r =-8.934 * 10^6 ; 
N_delta_a = -5.095 * 10^4 ;N_delta_r = -3.246 * 10^7;