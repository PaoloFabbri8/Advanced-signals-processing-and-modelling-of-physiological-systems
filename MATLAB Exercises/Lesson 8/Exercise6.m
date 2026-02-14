% MatLab Exercise 6: zero-phase filtering
% The filtering of off-line signals can be implemented so that the output signal does not have a phase shift.
% Compare the phase-zero approach with the effects of normal filtering.
% 1. Construct a 5th order low pass Butterworth filter, with a cut-off frequency of 10 Hz 
% (consider a sampling rate of Fs = 100 Hz).

Fs = 100;
order = 5;
F_cut = 10;
Wn = F_cut / (Fs/2);
[b_butt, a_butt] = butter(order, Wn, 'low');

% 2. Calculate the transfer function and the group delay.
[h, f] = freqz(b_butt, a_butt, 512, Fs);
[gd, f_gd] = grpdelay(b_butt, a_butt, 512, Fs);

% 3. Generate two test signals: sinus waves with frequencies of 5 or 8 Hz, amplitude A = 1, and a duration of 1 s, 
% combined with a Hanning window.
f1 = 5; 
f2 = 8; 
A = 1; 
T = 1/Fs;
Ts = 0:T:1-T;
signal1 = A * sin(2 * pi * f1 * Ts) .* hann(length(Ts))';
signal2 = A * sin(2 * pi * f2 * Ts) .* hann(length(Ts))';
combinedSignal = signal1 + signal2;

% 4. Filter the signal with the standard filtering (filter) and zero-phase delay (filtfilt) approach.
filtered_standard = filter(b_butt, a_butt, combinedSignal);

filtered_zerophase = filtfilt(b_butt, a_butt, combinedSignal);

% 5. Plot the results of the two filtering approaches.

figure;
hold on
plot(Ts, filtered_standard, 'r', 'LineWidth', 1.5);
plot(Ts, filtered_zerophase, 'b', 'LineWidth', 1.5);

title('Standard vs Zero-Phase Filtering Comparison');
xlabel('Time (s)');
ylabel('Amplitude');
legend('Original (windowed)', 'Standard Filter', 'Zero-Phase Filter');
grid on;