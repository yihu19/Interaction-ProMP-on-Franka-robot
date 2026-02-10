function [q_mean,q_cov,qdot_mean,qdot_cov]=theta_to_trajectory(w_mean_new,w_icov_new,nJoints,nBasis,nTraj,dt,Gn,Gndot)
        
   for j=1:nJoints
       
        ind = [(j-1)*nBasis+1:1:j*nBasis];
        w_mean_divided  = w_mean_new(ind);
        w_Sigma_divided = w_icov_new(ind,ind);
        w_Sigma_ii    = diag( w_Sigma_divided );
        
        x_mean         = [];
        x_Sigma_ii     = [];
        xdot_mean      = [];
        xdot_Sigma_ii  = [];
        
       for i = 1:(nTraj)

            timePoint = i*dt;
            timePointIndex = round( timePoint / dt);
            
            Psi_t   = Gn(timePointIndex,:);
            Psi_td  = Gndot(timePointIndex,:);

            % Put basis and basis_d together for t and t+1
            Phi_t =  [ Psi_t' ,  Psi_td' ];

            mu_x  = Phi_t'  * w_mean_divided;

            Sigma_t       = Phi_t'  * w_Sigma_divided * Phi_t;  % current
            
            x_mean        = [x_mean          mu_x(1)];
            xdot_mean     = [xdot_mean       mu_x(2)];            
            x_Sigma_ii    = [x_Sigma_ii      Sigma_t(1,1)];        
            xdot_Sigma_ii = [xdot_Sigma_ii   Sigma_t(2,2)];

       end      
       
       q_mean{j}=x_mean;
       q_cov{j}=x_Sigma_ii;
       qdot_mean{j}=xdot_mean;
       qdot_cov{j}=xdot_Sigma_ii;
       
       
   end
             
end