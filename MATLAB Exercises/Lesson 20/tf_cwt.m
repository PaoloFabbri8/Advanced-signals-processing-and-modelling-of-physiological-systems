function [P,freqs,t]=tf_cwt(x,MinF,MaxF,Fs,varargin)

% Continuous wavelet transform
% x - signal
% MinF, MaxF - frequency range [Hz]
% Fs  - sampling frequency
% w - if present, Morlet wavelet parameter(number of oscillations per wavelet). 
% Default value w = 7.
% df - if present, frequency step. Default value df = 7.
% Copyright Jaros³aw Zygierewicz & Maciej Kaminski, 2012

w = 7;
df = 1;
doplot = false;
switch nargin
    case 0:3
        disp('tf_cwt - not enough input arguments');
        return
    case 4

    case 5
        w=varargin{1};
    case 2
        w=varargin{1};
        df=varargin{2};
    otherwise
        w=varargin{1};
        df=varargin{2};
        doplot=varargin{3};
end

T = length(x)/Fs;
M = length(x);
t = 0:1/Fs:T; t(end) = [];
freqs = MinF:df:MaxF; freqs(end) = [];
freqs = freqs';
P = zeros(length(freqs),M);
X = fft(x);

for i=1:length(freqs)
    f = freqs(i);
    s = T*f/(2*w);
    psi = fft(tf_morlet(M,w,s,true));
    psi = psi./sqrt(sum(abs(psi).^2));
    tmp = fftshift(ifft(X.*psi));
    P(i,:) = abs(tmp).^2;
end

if doplot
    pcolor(linspace(0,T,size(P,2)),linspace(MinF,MaxF,size(P,1)),P); 
    shading interp;
end