% Exercise 3 Estimate of Dominant Frequency
% 1. Load the «AFdataok.mat» file. It includes two matrices:
% - AFdataRA = 5615 x 12 matrix, which contains 12 right atrial EGMs (columns) of 5615 ms length ( rows, fs=1000 Hz);
% - AFdataLA = 5615 x 12 matrix, which contains 12 left atrial EGMs (columns) of 5615 ms length (rows, fs=1000 Hz);
% Import dataset
load("AFdataok.mat");

column_AFdataRA = AFdataRA(:, 1);
column_AFdataLA = AFdataLA(:, 1);

% 2. Implement the preprocessing of the data by the following steps:
% - bandpass: 40-250 Hz, 2° order Butterworth;
% - rectification;
% - lowpass: 20 Hz, 2° order Butterworth.
% and display the results of the filtering.

fs = 1000;
N = 5615;
t = (0:N-1)/fs;

[bp, ap] = butter(2, [40 250]/(fs/2), "bandpass");
AF_filtered_RA = filter(bp, ap, column_AFdataRA);
AF_filtered_LA = filter(bp, ap, column_AFdataLA);

AF_filtered_RA = abs(AF_filtered_RA);
AF_filtered_LA = abs(AF_filtered_LA);

disp("coefficients:")
disp([bp, ap])

[bl, al] = butter(2, 20/(fs/2), "low");
AF_filtered_RA_low = filter(bl, al, AF_filtered_RA);
AF_filtered_LA_low = filter(bl, al, AF_filtered_LA);

disp("coefficients:");
disp([bl, al]);

%Visualization of the filtered signals
figure;
subplot(2,1,1)
plot(t, column_AFdataRA); hold on;
plot(t, AF_filtered_RA_low, 'r');
xlabel('Time (s)'); ylabel('Amplitude');
title('Right Atrium EGM - Original vs Filtered');
legend('Original', 'Filtered');

subplot(2,1,2)
plot(t, column_AFdataLA); hold on;
plot(t, AF_filtered_LA_low, 'r');
xlabel('Time (s)'); ylabel('Amplitude');
title('Left Atrium EGM - Original vs Filtered');
legend('Original', 'Filtered');

%3. Calculate the signal power spectrum by the Periodogram and/or Welch approach, previously implemented 
% (you have to tune the number of windows) and display the results.

windowH = hamming(N);%Hamming
nfft=N;

[Pww_RA,fP_RA]= periodogram(AF_filtered_RA_low, windowH, nfft, fs);
[Pww_LA, fP_LA] = periodogram(AF_filtered_LA_low, windowH, nfft, fs);


figure;
subplot(1,2,1)
set(gcf,'Color','w');
plot(fP_RA, 10*log10(Pww_RA),'-b');%periodogram spectrum

subplot(1,2,2)
set(gcf,'Color','w');
plot(fP_LA, 10*log10(Pww_LA),'-b');%periodogram spectrum

% 4. Detect the maximum of the spectrum in the interval of physiological interest (4-10 Hz) and identify the corresponding
% frequency (DF). Superimpose the identified DF on the power spectrum. Look at the signal in the time domain. What does the
% inverse of the DF correspond to?

% Band 4-10 Hz
freq_mask = fP_RA >= 4 & fP_RA <= 10;
P_band = Pww_RA(freq_mask);
f_band = fP_RA(freq_mask);

[~, idx] = max(P_band);
DF = f_band(idx);          % dominant frequency in Hz
period = 1/DF;  

figure;
plot(fP_RA, 10*log10(Pww_RA)); hold on;
xline(DF, 'r--', sprintf('DF=%.3f Hz', DF));
xlim([0 50]); xlabel('Freq (Hz)'); ylabel('PSD (dB)');
title('Periodogram RA with DF');


Nb_win = 800;%number of windows for the average
overl=0;%if overlap=0, windows are not overlapped; if overlap=1, half-window overlap is used
if overl==0
    overlap = 0;
    win_len = floor(N/Nb_win);
    window = hamming(win_len);%the window type can be changed
else
    win_len = floor(2*N/(Nb_win+1));
    window = hamming(win_len);
    overlap = round(win_len/2);
end

%The evaluation of the spectrum is implemented in function pwelch:
[P_w_RA, f_w_RA] = pwelch(AF_filtered_RA_low, window, overlap, win_len, fs);
[P_w_LA, f_w_LA] = pwelch(AF_filtered_LA_low, window, overlap, win_len, fs);
