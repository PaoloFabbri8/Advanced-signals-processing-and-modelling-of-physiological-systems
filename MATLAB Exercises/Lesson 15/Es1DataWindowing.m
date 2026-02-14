close all;
clear all;

% Parameters
N = 256;                % Number of samples
N2 = 1024;
f0 = 10.3;             % Frequency of sine wave (non-integer to induce leakage)
f1 = 50.4;              % Frequency of the second sine wave (you can change the distance between the two components)
fs = 100;              % Sampling frequency
t = (0:N-1)/fs;        % Time vector

%Changing the frequency of the second wave means changing teh position of
%the two peaks, as we increase the frequency the distance between the peaks
%arise, viceversa the peaks becomes closer 

% Signal: single sine wave
x1 = sin(2*pi*f0*t); %single sinusoid
x2 = sin(2*pi*f0*t)+sin(2*pi*f1*t); %composition of two sinusoids with different frequencies

x = x2;% you can set the analyzed signal to x1 or x2

%If we use the x2 signal, the one composed by two sinusoids, the signal out of the periodogram function as two peaks instead of a
%single one 

% Plot the signal
figure;
set(gcf,'Color','w');
plot(t,x);
xlabel('time (s)');

% Calculate and show the spectrum obtained with different frequency
% windows
figure;
set(gcf,'Color','w');
subplot(2,2,1);
periodogram(x, [], N2, fs, 'psd');
title('Periodogram - No Windowing');

% With Hann window
subplot(2,2,2);
periodogram(x, hann(N), N2, fs, 'psd');
title('Periodogram - Hann Window');

% With Hamming window
subplot(2,2,3);
periodogram(x, hamming(N), N2, fs, 'psd');
title('Periodogram - Hamming Window');

% With Kaiser window
subplot(2,2,4)
periodogram(x, kaiser(N, 5), N2, fs, 'psd');
title('Periodogram - Kaiser Window');

% With Triang window
subplot(2,2,4)
periodogram(x, triang(N), N2, fs, 'psd');
title('Periodogram - Triang Window');