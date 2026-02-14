%%%%%%% Calculation of the spectrogram using Matlab built-in function
%%%%%%% from the Signal Processing Toolbox
clear all;
close all;

% 1. Prepare a non-stationary test signal s, 
% with frequency varying linearly over time (a linear chirp),  
% sampled at 1000 Hz and lasting for 4 s.
Fs = 1000;
T = 4;
t = 0:1/Fs:T-1/Fs;
s = sin(2*pi*t.* (5*t +5));
% from the definition of s, you can see that the frequency f 
% is given by the linear function (5*t+5)

% Plot the linear chirp
figure(1);
set(gcf,'Color','w');
plot(t,s);
xlabel('Time [s]')

% 2. Create a Hamming window of length "len" samples to window the signal
len = 200; % lenght of the window, see how properties changes, when len changes
w = hamming(len)';

% Plot the Hamming window
figure(2);
set(gcf,'Color','w');
plot(w);
xlabel('Time [samples]')

% Matlab function: 
% [Sp,f,t] = spectrogram(x,window,noverlap,nfft,Fs)
% inputs: x=signal; window; noverlap (here, half-window); 
% nfft (here, window lenght); sampling frequency
% outputs:
% Sp = each column of s contains an estimate of the short-term, time-localized frequency content of x.
% The magnitude of Sp gives the spectrogram.
% f = frequency axis; t = time axis
[Sp,f_sp,t_sp] = spectrogram(s,w,length(w)/2,length(w),Fs);

% Plot of the results
figure(3)
set(gcf,'Color','w');
subplot(2,1,1) % plot the signal and currently analysed fragment
plot(t,s);
xlabel('Time');
ylabel('Amplitude');

subplot(2,1,2) % plot the spectrogram in colorscale
imagesc(t_sp,f_sp,Sp.*conj(Sp)); % Sp*conj(Sp)=magnitude of Sp
set(gca,'Ydir','Normal');
xlabel('Time');
ylabel('Frequency');
ylim([0,50]);

