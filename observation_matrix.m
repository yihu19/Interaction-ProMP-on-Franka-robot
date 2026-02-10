function [H] = observation_matrix(k, Gn,Gn_d, desired_joint,desired_velocity,nJoints,nBasis)

    % return the value of all bases at the specified normalizedTime
    Hq_measured    = Gn(k,:); 
    Hqdot_measured = Gn_d(k,:);
    
    % for joints that are not being measured the basis are zero
    Hq_unmeasured    = zeros(1,nBasis);
    Hqdot_unmeasured = zeros(1,nBasis);
    
   
    % create the full observation matrix
    % fprintf('***Creating obs. matrix\n')
    for j=1:nJoints
        %fprintf('\nJoint %g\n', j);
        
        % adding features for position
        if  isempty(desired_joint)
            %fprintf('No Position features\n')
            H_temp = Hq_unmeasured;
        else
            if sum(j==desired_joint)==0
                %fprintf('No Position features\n')
                H_temp = Hq_unmeasured;
            else
                %fprintf('Position features added\n')
                H_temp = Hq_measured;                
            end
        end
        
        % adding features for velocity
        if isempty(desired_velocity)
            %fprintf('No velocity features\n')
            H_temp = [H_temp; Hqdot_unmeasured];
        else
            if sum(j==desired_velocity)==0
                %fprintf('No velocity features\n')
                H_temp = [H_temp; Hqdot_unmeasured];
            else
                %fprintf('Velocity features added\n')
                H_temp = [H_temp; Hqdot_measured];                
            end  
        end
        H{j} = H_temp;
    end

    % create the block diagonal matrix
    H = blkdiag( H{:} );
 
end
    
    