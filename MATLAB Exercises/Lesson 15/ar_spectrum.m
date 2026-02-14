function [Sp, f] = ar_spectrum(a, epsilon, Fs, N)
% [Sp, f] = ar_spectrum(a, epsilon, Fs, N)

% This function computes the power spectral density of an autoregessive
% process determined by the vector of coefficients a and the variance
% epsilon^2. 
% Fs - the sampling frequency,
% N - number of frequency values at which the spectrum is evaluated,
% The function returns:
% Sp - power spectral density
% f - the frequency axis

f = linspace(0,Fs/2,N);
z = exp(1j*2*pi*f/Fs);
A = -1 * ones(1,N) + 1j*zeros(1,N);
for i =1: length(a)
    A =A+ a(i)*z.^(-(i));
end
H = 1./A;
Sp = H.*conj(H)* epsilon^2; 
Sp = Sp/(Fs/2);
Sp = real(Sp);