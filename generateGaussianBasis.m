function [basis_n, basisD_n] = generateGaussianBasis( phase, mu, sigma)

    basisCenter = mu;

    z   = phase;

    %> (z - basisCenter)
    z_minus_center = bsxfun(@minus, z, basisCenter );
    at = bsxfun(@times, z_minus_center, 1./sigma);
    
    % computing and normalizing basis (order 0)
    basis     = bsxfun(@times, exp( -0.5 * at.^2 ), 1./sigma/sqrt(2*pi) );
    basis_sum = sum(basis,2);
    basis_n   = bsxfun(@times, basis, 1 ./ basis_sum);

    z_minus_center_sigma = bsxfun(@times, -z_minus_center, 1./(sigma.^2) );

    %> derivative of the basis
    basisD     =  z_minus_center_sigma .* basis; % closed form

    % normalizing basisD
    basisD_sum = sum(basisD,2);
    basisD_n_a = bsxfun(@times, basisD, basis_sum);
    basisD_n_b = bsxfun(@times, basis, basisD_sum);
    basisD_n   = bsxfun(@times, basisD_n_a - basisD_n_b, 1 ./(basis_sum.^2) ); 

end