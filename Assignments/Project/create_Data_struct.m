function ret = create_Data_struct()
    ret.m = 0; %Mass [kg]
    ret.W = 0; %Weight [N]
    ret.S = 0; %Wing area [m^2]
    ret.c_bar = 0; % mean chord [m]
    ret.b = 0; % wing span [m]
    ret.I_xx = 0; % moment of inertia [kg m^2]
    ret.I_yy = 0;
    ret.I_zz = 0;
    ret.I_zx = 0;
    ret.U_e = 0; % steady flight velocity [m/s]
    ret.rho = 1.255; % density [kg/m^3]
    ret.g = 9.81; % gravity [m/s^2]
    ret.theta_e = 0;
    
    Data.C_w_e = 0; % non-dimensional term of weight \hat{mg}
    Data.C_L_e = 0; % initial C_L lift coefficients
    Data.C_D_e = 0; % initial C_D lift coefficients (given)
    Data.C_z_e = 0;
    Data.C_x_e = 0; % ???? sin(theta_o)
    Data.C_T_e = 0;
    Data.C_m_e = 0;
end