% Exercise 1
% 1. Generate a square wave of amplitude 1, frequency 10 Hz, lasting for T = 5 s, sampled at 128 Hz (NB. you can use function 'square(2*pi*f*t)').

A = 1;
f = 10;
T = 5;
fs = 128;
Ts = 1/fs;
t = 0:Ts:T-Ts;




% 2. Draw the generated signal.

figure
plot(t, x)
title('Square signal')
xlabel('Time [s]')
ylabel('Amplitude')

% 3. Calculate the FFT coefficients.

coef = fft(x);

% 4. Construct the magnitude spectrum.
N = length(coef);
k = 0:N-1;

fk = (k*fs) / N;

figure
stem(fk, abs(coef))
title('Magnitude Spectrum')
xlabel('Frequency [hz]')
ylabel('Amplitude')

% 5. Compare the FFT outputs with what we have seen in the formulas.
% The FFT magnitude spectrum shows peaks only at odd multiples of the fundamental frequency (10 Hz, 30 Hz, 50 Hz, ...). 
% This matches the theoretical Fourier series of a square wave, where only odd harmonics are present.

% 6. See how the spectrum improve if you increase the sampling frequency to 2kHz.

fs_new = 2000; 
Ts_new = 1/fs_new;
t_new = 0:Ts_new:T-Ts_new;

x_new = A * square(2*pi*f*t_new);

figure
plot(t_new, x_new)
title('Square signal (2 Khz)')
xlabel('Time [s]')
ylabel('Amplitude')

% 3. Calculate the FFT coefficients.

coef_new = fft(x_new);

% 4. Construct the magnitude spectrum.
N = length(coef_new);
k_new = 0:N-1;

fk_new = (k_new*fs_new) / N;

figure
stem(fk_new, abs(coef_new))
title('Magnitude Spectrum')
xlabel('Frequency [hz]')
ylabel('Amplitude')
