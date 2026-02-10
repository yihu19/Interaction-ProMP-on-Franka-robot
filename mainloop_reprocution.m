
load Panda_data;

needle_data=data(4:6,:);

index_needle=[];

for i=1:size(needle_data,2)-1
    
    if needle_data(:,i)~=0&needle_data(:,i+1)==0
        index_needle=[index_needle;i];
    end
    
    if needle_data(:,i)==0&needle_data(:,i+1)~=0
        index_needle=[index_needle;i+1];
    end
    
end


needle_test_data=needle_data(:,index_needle(1):index_needle(2));


needle_test_ias=needle_test_data';

xorig_needle  = linspace(1, 100, size(needle_test_ias,1));
xresample = linspace(1, 100,100);
needle_test_forced  = interp1(xorig_needle, needle_test_ias, xresample)';


needle_test_data_forced=needle_test_forced;


desired_position_index=[5,25,50,80];
num_index=size(desired_position_index,2);
desired_joint=[1,2,3];
desired_velocity=[];

sigma_obs=0.005;
Robs_pmp  = (sigma_obs^2)*eye( nJoints*2 );

for k=desired_position_index
    
    y_d=zeros(18,1);
    
    y_d(1,1)=needle_test_data_forced(1,k);
    y_d(3,1)=needle_test_data_forced(2,k);
    y_d(5,1)=needle_test_data_forced(3,k);

  
    [H] = observation_matrix(k, Gn,Gndot, desired_joint,desired_velocity,nJoints,nBasis);
    [w_mean_new,w_icov_new ] = KF_recursion(w_mean, w_icov, H, y_d, Robs_pmp);
    w_mean=w_mean_new;
    w_icov=w_icov_new;
    
    [q_mean,q_cov,qdot_mean,qdot_cov]=theta_to_trajectory(w_mean_new,w_icov_new,nJoints,nBasis,nTraj,dt,Gn,Gndot);
    
    
end

