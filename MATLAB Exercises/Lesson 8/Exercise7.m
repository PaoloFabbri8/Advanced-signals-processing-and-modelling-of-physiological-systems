% MatLab Exercise 7: stop-band filter for 50 Hz noise
%1. Implement a Chebyshev type II notch (stop-band) filter to cut the power line at 50 Hz.
% Fs = 100;
% Wp = [50-w/2,50+w/2] / (Fs / 2);
% Rp = 10;
% order = 1;
Fs = 1000;
w = 10;
Wp = [50-w/2, 50+w/2] / (Fs / 2);
Rp = 10;
order = 1;
% Design the Chebyshev type II notch filter
[b, a] = cheby2(order, Rp, Wp, "stop");

% 2. Calculate the magnitude transfer function and the group delay, and look at the results for changing window w.
% Calculate the frequency response of the filter
[H, f] = freqz(b, a, 1024, Fs);   
[gd, f_gd] = grpdelay(b, a, 1024, Fs);
mag_dB = 20*log10(abs(H));

subplot(2,1,1);
plot(f, mag_dB);
grid on;
title('Magnitude Transfer Function');
ylabel('Magnitude (dB)');
xlabel('Frequency (Hz)');

subplot(2,1,2);
plot(f_gd, gd);
grid on;
title('Group Delay');
ylabel('Delay (samples)');
xlabel('Frequency (Hz)');

%3. Generate a test signal made up of a sinus wave of 5 s duration, frequency of 5 Hz and amplitude of 100, 
% corrupted by 50 Hz noise at an amplitude of 20.
duration = 5;           
t = 0:1/Fs:duration-1/Fs; 

A = 100;               
f_signal = 5;           
A_noise = 20;           
f_noise = 50;           

clean_signal = A * sin(2*pi*f_signal*t);
noise = A_noise * sin(2*pi*f_noise*t);
corrupted_signal = clean_signal + noise;

% 4. Filter the signal with zero-phase delay approach.
filtered_signal = filtfilt(b, a, corrupted_signal);

% 5. Plot the original and filtered signal.
figure
subplot(2,2,1);
plot(t, corrupted_signal, 'r');
title('Corrupted signal');

subplot(2,2,2);
plot(t, filtered_signal, 'b', 'LineWidth', 1.5);
title('Filtered signal');

% 6. Plot the magnitude of the FFT of the original and filtered signal.

L = length(t);           
f_axis = (0:L-1)*(Fs/L);    

% Calculate FFT
Y_orig = abs(fft(corrupted_signal)/L);
Y_filt = abs(fft(filtered_signal)/L);

subplot(2,2,3);
plot(f_axis, Y_orig, 'r');
title('FFT Corrupted signal');
xlabel('Hz'); ylabel('|Y|');
xlim([0 100]); 

subplot(2,2,4);
plot(f_axis, Y_filt, 'b', 'LineWidth', 1.5);
title('FFT Filtered signal');
xlabel('Hz'); ylabel('|Y|');
xlim([0 100]);

% 7. Look what happens if the window w is very narrow and the noise has a frequency slightly different from 50 Hz.

w_narrow = 1; 
f_noise_mismatch = 52; 

Wp_narrow = [50 - w_narrow/2, 50 + w_narrow/2] / (Fs / 2);
[b_n, a_n] = cheby2(order, Rp, Wp_narrow, "stop");

noise_mismatch = A_noise * sin(2*pi*f_noise_mismatch*t);
corrupted_mismatch = clean_signal + noise_mismatch;

filtered_mismatch = filtfilt(b_n, a_n, corrupted_mismatch);

Y_mismatch_orig = abs(fft(corrupted_mismatch)/L);
Y_mismatch_filt = abs(fft(filtered_mismatch)/L);

figure;

% Time Domain Comparison
subplot(2,2,1);
plot(t, corrupted_mismatch, 'r'); xlim([0 0.5]);
title(['Input: Noise at ', num2str(f_noise_mismatch), ' Hz']);
xlabel('Time (s)');

subplot(2,2,2);
plot(t, filtered_mismatch, 'k'); xlim([0 0.5]);
title(['Filtered (w = ', num2str(w_narrow), ' Hz at 50Hz)']);
xlabel('Time (s)');

% Frequency Domain (FFT) Comparison
subplot(2,2,3);
plot(f_axis, Y_mismatch_orig, 'r'); xlim([0 100]);
title('FFT: Original with 52Hz Noise');
xlabel('Frequency (Hz)');

subplot(2,2,4);
plot(f_axis, Y_mismatch_filt, 'k'); xlim([0 100]);
title('FFT: Filter missed the noise');
xlabel('Frequency (Hz)');