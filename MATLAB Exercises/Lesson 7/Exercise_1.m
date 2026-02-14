% Exercise 1
% 1. Generate a signal that is a sum of sine waves with frequencies f = 30 Hz and f = 21 Hz, amplitudes A = 2 and A = 5, 
% phases pi/3 and pi/4 and the constant component 0.5, lasting for T = 5 s, sampled at 128 Hz.

% Params
fs = 128;         
Ts = 1/fs;         
T = 5;             

f1 = 30;
f2 = 21;
A1 = 2;
A2 = 5;
phi1 = pi/3;
phi2 = pi/4;
constant = 0.5;

t = 0:Ts:(T-Ts);

signal1 = A1 * sin(2*pi*f1*t + phi1);
signal2 = A2 * sin(2*pi*f2*t + phi2);

x = signal1 +signal2 + constant;


% 2. Draw the generated signals (i.e., single sinusoids and composed one).
figure

% Signal 1
subplot(3,1,1)
plot(t, signal1)
title('Signal1')
xlabel('Time [s]')
ylabel('Amplitude')

% Signal 2
subplot(3,1,2)
plot(t, signal2)
title('Signal2')
xlabel('Time [s]')
ylabel('Amplitude')

% Composed signal
subplot(3,1,3)
plot(t, x)
title('Composed Signal')
xlabel('Time [s]')
ylabel('Amplitude')


% 3. Calculate the FFT coefficients (for single and composed sinusoids).

coef1 = fft(signal1);
coef2 = fft(signal2);
coef_composed = fft(x);

% 4. Construct the magnitude spectrum by stemming the magnitude of the coefficients as a function of coefficient numbers 
% and then of frequency (you must construct the frequency axis in an appropriate way).

N = length(coef_composed);
k = 0:N-1;              

figure
stem(k, abs(coef_composed))
xlabel('Coefficient index k')
ylabel('|X[k]|')
title('Magnitude spectrum vs coefficient index')

fk = k * fs / N;

figure
stem(fk, abs(coef_composed))
xlabel('Frequency [Hz]')
ylabel('|X(f)|')
title('Magnitude spectrum vs frequency')

% 5. Compare the FFT outputs with the description of waves provided in 1.

% We can clearly see the peaks at 21 Hz and 30 Hz, which matches the description of the composed signal containing 
% two sinusoids at these frequencies. Additionally, in the second part of the spectrum (above N/2), we observe 
% the mirrored peaks corresponding to the negative frequencies of the signal, as expected for a real-valued signal. 
% These negative-frequency components are symmetric to the positive-frequency ones.

% 6. Corrupt the signal with white noise of increasing amplitudes and look at the changes in the signal and in the magnitude spectrum.

noise_amplitude = 1;                
noise = noise_amplitude * randn(size(x));

x_noisy = x + noise;
coef_noisy = fft(x_noisy);

N = length(coef_noisy);
k = 0:N-1;
fk_noise = k * fs / N;

figure
stem(fk_noise, abs(x_noisy))
xlabel('Frequency [Hz]')
ylabel('|X(f)|')
title('Magnitude spectrum vs frequency')