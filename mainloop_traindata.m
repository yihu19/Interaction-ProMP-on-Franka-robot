clc 
clear

load Panda_data;
needle_data=data_yi(4:6,:);
panda_data=data_yi(10:15,:);

dt=0.01;
ndemo=7;

[needle_panda_data,needle_panda_data_ias,needle_data_ias] = data_process(needle_data,panda_data,ndemo);

nJoints = size(needle_panda_data_ias{1},2);
nDemo = size(needle_panda_data_ias,1);
nTraj = size(needle_panda_data_ias{1},1);
nBasis=30;

mu_location = linspace(0,1,nBasis);

%%Phase
z1   = dt:dt:1; 
phase = z1'; 

% this is noise to be added in the matrix diagonal such that inversion is stable
my_linRegRidgeFactor = 1e-8*eye(size(mu_location,2),size(mu_location,2) );   

sigma = 0.05*ones(1,nBasis);

[Gn, Gndot] = generateGaussianBasis( phase, mu_location, sigma);

[ww,w_mean,w_icov] = least_square_on_weights(nDemo,nJoints,nBasis,my_linRegRidgeFactor, Gn, needle_panda_data_ias);

