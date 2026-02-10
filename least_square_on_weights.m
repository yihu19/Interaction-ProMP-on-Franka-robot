function [ww,w_mean,w_cov] = least_square_on_weights(nDemo,nJoints,nBasis,my_linRegRidgeFactor, Gn, demoq)
        % This computes the weights for the trajectory  
  
        % find weights by normal solution with Moore-Penrose Pseudo-Inverse
        MPPI = (Gn'*Gn  + my_linRegRidgeFactor) \ Gn';      
        
        % First get the weights of each trajectory for each joint
        for j=1:nJoints
            w{j}=[];
            for k = 1:nDemo
                w_   = MPPI*demoq{k}(:,j);
                w{j} = [w{j} ; w_'];
            end
        end
        
        w_full=[];
        
        % put all weights of all joints
        for j=1:nJoints
            w_full = [w_full w{j}];
        end
        
        ww = w_full;
        w_mean = mean(w_full)';
        w_cov  = cov(w_full);
        
        %%%improve covariance
%         [w_icov, w_covchol] = ...
%                  post_processing_covariance(w_cov, nJoints*nBasis, nDemo);
         
end % learn weights