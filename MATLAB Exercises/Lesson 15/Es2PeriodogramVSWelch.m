close all;
clear all;

% Comparison of methods for Non-parametric methods for estimating power spectral density
% We consider as signal, the realization of an autoregressive process, 
% for which it is possible to calculate the analytical spectrum.  

% For reproducibility let's set the seed of random number generator
rng(42);

%Let's set the AR coefficients:
a=[0.6,-0.7,0.3,-0.5];
%and the stadard deviation (input) of the process:
epsilon=10;
%The model order is:
p = length(a);

%Let's set the sampling frequency and time span of the signal:
Fs = 200;% sampling frequency
T = 100;% duration of the process
%The time axis is:
t = 0:1/Fs:T-1/Fs;
%Length of the time series is:
N=T*Fs;

%Let's generate a realization of the process:
x=zeros(1,N);
for i= p +1 :N% it starts when you have enough samples in the past
    x(i)= a*x(i-1:-1:i-p)' + epsilon*randn();
end

%Let's plot the time series:
figure();
set(gcf,'Color','w');
plot(t,x);
xlabel('Time [s]');
title('Signal');

%The autoregressive model has the analytical power spectral density, 
% which can be computed from the transfer function of the process according to theoretical equations
% This spectrum is the theoretical reference for the exercise
[Sp, f]= ar_spectrum(a, epsilon, Fs, N);

%1. Let's compute the power spectral density estimate by means of the Periodogram
% We can compute it by using the rectangular window or by other windowing methods (try different approaches) 
windowH = hamming(N);%Hamming
windowP = ones(N,1);%rectangular

nfft=N;

[Pww,fP]=periodogram(x,windowH,nfft,Fs);

%Plot the periodogram figure
figure;
set(gcf,'Color','w');
plot(fP,Pww,'-b');%periodogram spectrum
hold on;
plot(f,Sp,'r','LineWidth',2);%theoretical spectrum

%2. Let's compute the power spectral density estimate by means of the Welch's Method
% We need to set the number of windows used for the estimation:
%Try the other number of windows and observe the related changes in the variability of the estimated spectrum and on its frequency resolution. For Nb_win = 1 it coresponds to the standard peridogram. Nb_win = 8 is the defaylt for pwelch function.
Nb_win = 300;%number of windows for the average
overl=1;%if overlap=0, windows are not overlapped; if overlap=1, half-window overlap is used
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
[P_w, f_w]=pwelch(x,window,overlap,win_len,Fs);
%[P_w, f_w]=pwelch(x,window,overlap,1024,Fs);
%Plot the Welch spectrum with the theoretical spectrum:
figure()
plot(f_w,P_w,'-b');
hold on
plot(f,Sp,'r','LineWidth',2);
hold off
xlabel('Frequency [Hz]')
title('Power Spectral Density')
legend( ['Welch PSD for ',num2str(Nb_win), ' windows'],'Theoretical PSD')
