function output=tf_morlet(M, varargin)

% Morlet wavelet
% M - length of the wavelet
% w - if present, Morlet wavelet paramter (number of oscillations per
% wavelet). Default value w = 5.
% s - if present, scaling factor. Default value s = 1.
% complete - if present, whether to use the complete or the standard version. 
% Default value complete = True.
% The complete version of the Morlet wavelet, with a correction term
% improves admissibility. For w greater than 5, the correction term is negligible.
% The admissibility is a condition for a successful inverse transform and
% implies that a wavelet must integrate to zero.
% Copyright Jaros³aw Zygierewicz & Maciej Kaminski, 

w = 5;
s = 1;
complete = true;
switch nargin
    case 0
        disp('tf_morlet - not enough arguments given');
        return
    case 1

    case 2
        w=varargin{1};
    case 3
        w=varargin{1};
        s=varargin{2};
    otherwise
        w=varargin{1};
        s=varargin{2};
        complete=varargin{3};
end

x = linspace(-s*2*pi, s*2*pi, M);
output = exp(i*w*x);

if complete
    output = output-exp(-0.5*w^2);
end

output = output.*exp(-0.5*(x.^2)).*pi^(-0.25);
