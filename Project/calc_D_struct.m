function ret = calc_D_struct(Coef, Der, Dat)
    const_1 = 0.5 .* Dat.rho .* Dat.U_e .* Dat.S;
    const_2 = 0.25 .* Dat.rho .* Dat.c_bar .* Dat.S;
    
    Der.X.u = (Coef.x.u + 2 .* Dat.C_x_e) .* const_1; 
    Der.X.w = Coef.x.alpha .* const_1; 
    Der.X.q = Coef.x.q .* 0.5 .* Dat.c_bar .* const_1;
    Der.X.u_dot = Coef.x.u_dot .* const_2;
    Der.X.w_dot = Coef.x.alpha_dot .* const_2;
    Der.X.q_dot = Coef.x.q_dot .* 0.5 .* Dat.c_bar .* const_2;
    Der.X.delta_e = Coef.x.delta_e .* Dat.U_e .* const_1;
    Der.X.delta_p = Coef.x.delta_p .* Dat.U_e .* const_1;
    
    Der.Z.u = (Coef.z.u + 2 .* Dat.C_z_e) .* const_1; 
    Der.Z.w = Coef.z.alpha .* const_1; 
    Der.Z.q = Coef.z.q .* 0.5 .* Dat.c_bar .* const_1;
    Der.Z.u_dot = Coef.z.u_dot .* const_2;
    Der.Z.w_dot = Coef.z.alpha_dot .* const_2;
    Der.Z.q_dot = Coef.z.q_dot .* 0.5 .* Dat.c_bar .* const_2;
    Der.Z.delta_e = Coef.z.delta_e .* Dat.U_e .* const_1;
    %Der.Z.delta_p = 0; % Definition Lecture Notes
    Der.Z.delta_p = Coef.z.delta_p .* Dat.U_e .* const_1; % Definition Etkin
    
    Der.M.u = (Coef.m.u + 2 .* Dat.C_m_e) .* Dat.c_bar .* const_1; 
    Der.M.w = Coef.m.alpha .* Dat.c_bar .* const_1; 
    Der.M.q = Coef.m.q .* 0.5 .* Dat.c_bar.^2 .* const_1;
    Der.M.u_dot = Coef.m.u_dot .* Dat.c_bar .* const_2;
    Der.M.w_dot = Coef.m.alpha_dot .* Dat.c_bar .* const_2;
    Der.M.q_dot = Coef.m.q_dot .* 0.5 .* Dat.c_bar.^2 .* const_2;
    Der.M.delta_e = Coef.m.delta_e .* Dat.U_e .* Dat.c_bar .* const_1;
    %Der.M.delta_p = 0; % Definition Lecture Notes
    Der.M.delta_p = Coef.m.delta_p .* Dat.U_e .* Dat.c_bar .* const_1; % Definition Etkin
    
    const_3 = 0.5 .* Dat.rho .* Dat.U_e .* Dat.S;
    const_4 = 0.25 .* Dat.rho .* Dat.b .* Dat.S;
    
    Der.Y.v = Coef.y.beta .* const_3; 
    Der.Y.p = Coef.y.p .* 0.5 .* Dat.b .* const_3; 
    Der.Y.r = Coef.y.r .* 0.5 .* Dat.b .* const_3;
    Der.Y.v_dot = Coef.y.beta_dot .* const_4;
    Der.Y.p_dot = Coef.y.p_dot .* 0.5 .* Dat.b .* const_4;
    Der.Y.r_dot = Coef.y.r_dot .* 0.5 .* Dat.b .* const_4;
    Der.Y.delta_a = Coef.y.delta_a .* Dat.U_e .* const_3;
    Der.Y.delta_r = Coef.y.delta_r .* Dat.U_e .* const_3;
    
    Der.L.v = Coef.l.beta .* Dat.b .* const_3; 
    Der.L.p = Coef.l.p .* 0.5 .* Dat.b.^2 .* const_3; 
    Der.L.r = Coef.l.r .* 0.5 .* Dat.b.^2 .* const_3;
    Der.L.v_dot = Coef.l.beta_dot .* Dat.b .* const_4;
    Der.L.p_dot = Coef.l.p_dot .* 0.5 .* Dat.b.^2 .* const_4;
    Der.L.r_dot = Coef.l.r_dot .* 0.5 .* Dat.b.^2 .* const_4;
    %Der.L.delta_a = Coef.l.delta_a .* Dat.U_e .* const_3; % Definition Lecture Notes 
    Der.L.delta_a = Coef.l.delta_a .* Dat.b .* Dat.U_e .* const_3; % Definition Etkin
    Der.L.delta_r = Coef.l.delta_r .* Dat.b .* Dat.U_e .* const_3;
    
    Der.N.v = Coef.n.beta .* Dat.b .* const_3; 
    Der.N.p = Coef.n.p .* 0.5 .* Dat.b.^2 .* const_3; 
    Der.N.r = Coef.n.r .* 0.5 .* Dat.b.^2 .* const_3;
    Der.N.v_dot = Coef.n.beta_dot .* Dat.b .* const_4;
    Der.N.p_dot = Coef.n.p_dot .* 0.5 .* Dat.b.^2 .* const_4;
    Der.N.r_dot = Coef.n.r_dot .* 0.5 .* Dat.b.^2 .* const_4;
    %Der.N.delta_a = 0; % Definition Lecture Notes
    Der.N.delta_a = Coef.n.delta_a .* Dat.b .* Dat.U_e .* const_3; % Definition Etkin
    %Der.N.delta_r = Coef.n.delta_r .* Dat.b .* Dat.U_e .* Dat.c_bar .* const_3; % Definition Lecture Notes  
    Der.N.delta_r = Coef.n.delta_r .* Dat.b .* Dat.U_e .* const_3; % Definition Etkin
    
    ret = Der; 
end
