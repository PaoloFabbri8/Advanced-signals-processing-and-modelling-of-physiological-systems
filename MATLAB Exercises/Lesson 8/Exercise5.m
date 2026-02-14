% MatLab Exercise 5: IIR
% 1. Construct low-pass IIR filters with the following characteristics:
% Fs = 100;
% Wp = 10 / (Fs / 2); passband frequency edge
% Ws = 12 / (Fs / 2); stopband frequency edge
% Rp = 1; passband ripples
%Rs = 25; attenuation in the stop band.
% order = 5;

Fs = 100;
Wp = 10 / (Fs / 2); % passband frequency edge
Ws = 12 / (Fs / 2); % stopband frequency edge
Rp = 1; % passband ripples
Rs = 25; % attenuation in the stop band.
order = 5;

% 2. Construct:
% - a Butterworth filter (function butter(order, Wp))
% - a Chebyshev type I filter (function cheby1(order, Rp, Wp, 'low'));
% - a Chebyshev type II filter (function cheby2 (order, Rs, Ws, 'low'));
% - an elliptical filter (function ellip(order, Rp, Rs, Wp, 'low')).

[b_butt, a_butt] = butter(order, Wp, 'low');
[b_c1, a_c1] = cheby1(order, Rp, Wp, 'low');
[b_c2, a_c2] = cheby2(order, Rs, Ws, 'low');
[b_ell, a_ell] = ellip(order, Rp, Rs, Wp, 'low');


%3. Construct and compare the magnitude and phase response for the filters. Pay attention to the steepness of the response, 
% narrowness of the transition zone, and the ripples.

figure;

subplot(2,2,1)
freqz(b_butt, a_butt, 1024, Fs);
title('Butterworth');

subplot(2,2,2)
freqz(b_c1, a_c1, 1024, Fs);
title('Chebyshev I');

subplot(2,2,3)
freqz(b_c2, a_c2, 1024, Fs);
title('Chebyshev II');

subplot(2,2,4)
freqz(b_ell, a_ell, 1024, Fs);
title('Elliptic');

%4. Apply the filters to a composed wave, including the following frequencies of 5, 10, 12 Hz, and 
% compare the signals and spectra.

t = 0:1/Fs:2;
x = sin(2*pi*5*t) + sin(2*pi*10*t) + sin(2*pi*12*t);

y_butt = filter(b_butt, a_butt, x);
y_c1 = filter(b_c1, a_c1, x);
y_c2 = filter(b_c2, a_c2, x);
y_ell = filter(b_ell, a_ell, x);

% Graph 1: Comparison of signals in time domain
figure;
subplot(5,1,1)
plot(t, x);
title('Original signal (5 Hz + 10 Hz + 12 Hz)');
xlabel('Time [s]'); ylabel('Amplitude');
grid on;

subplot(5,1,2)
plot(t, y_butt);
title('Filtered signal - Butterworth');
xlabel('Time [s]'); ylabel('Amplitude');
grid on;

subplot(5,1,3)
plot(t, y_c1);
title('Filtered signal - Chebyshev I');
xlabel('Time [s]'); ylabel('Amplitude');
grid on;

subplot(5,1,4)
plot(t, y_c2);
title('Filtered signal - Chebyshev II');
xlabel('Time [s]'); ylabel('Amplitude');
grid on;

subplot(5,1,5)
plot(t, y_ell);
title('Filtered signal - Elliptic');
xlabel('Time [s]'); ylabel('Amplitude');
grid on;

% Graph 2: Comparison of spectra
figure;
subplot(5,1,1)
plot(f(1:N/2), abs(x(1:N/2))/N);
title('Spectrum of original signal');
xlabel('Frequency [Hz]'); ylabel('Amplitude');
grid on;
xlim([0 20]);

subplot(5,1,2)
plot(f(1:N/2), abs(y_butt(1:N/2))/N);
title('Spectrum - Butterworth');
xlabel('Frequency [Hz]'); ylabel('Amplitude');
grid on;
xlim([0 20]);

subplot(5,1,3)
plot(f(1:N/2), abs(y_c1(1:N/2))/N);
title('Spectrum - Chebyshev I');
xlabel('Frequency [Hz]'); ylabel('Amplitude');
grid on;
xlim([0 20]);

subplot(5,1,4)
plot(f(1:N/2), abs(y_c2(1:N/2))/N);
title('Spectrum - Chebyshev II');
xlabel('Frequency [Hz]'); ylabel('Amplitude');
grid on;
xlim([0 20]);

subplot(5,1,5)
plot(f(1:N/2), abs(y_ell(1:N/2))/N);
title('Spectrum - Elliptic');
xlabel('Frequency [Hz]'); ylabel('Amplitude');
grid on;
xlim([0 20]);