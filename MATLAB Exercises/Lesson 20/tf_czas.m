function t=tf_czas(varargin)

% Time axis generation 
% T - if present, duration. Default value T = 1.
% Fs  - if present, sampling frequency. Default value Fs = 128.
% Copyright Jaros³aw Zygierewicz & Maciej Kaminski, 2012


T=1;
Fs=128;
switch nargin
    case 0
        
    case 1
        T=varargin{1};
    otherwise
        T=varargin{1};
        Fs=varargin{2};
end

dt= 1/Fs;
t = 0:dt:T;
t(end)=[];
