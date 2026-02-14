%%%%%%% Calculation of the spectrogram using Matlab built-in function
%%%%%%% from the Signal Processing Toolbox
close all
clear all
% We use Gabor functions as a toy model to build the test signals
% to see different properties of the spectrogram.

% Parameters of the test signal. 
Fs = 1000;% Fs: sampling frequency in Hz.
T = 1;% T: duration of the generated signal in seconds,
phi =0;% phi: phase in radians,
sigma=0.0125;% sigma - width of the envelope in seconds,
f = 150;% f: frequency of oscillations in Hz

% Parameter for spectrogram reconstruction
nfft = 128;
w = hamming(nfft);
overlap = nfft-1;

%Conservation of time shifts
% Change the value of t0 (time in seconds, when 
% the Gaussian envelope of the Gabor function has the maximum)
% and observe how the time location of the Gabor function changes 
% and how the corresponding time-frequency representation 
% changes. Note the correspondence.
t0=0.5; %t0 - time in seconds, when the Gaussian envelope has the maximum
[s,t] = tf_gabor(t0, sigma, T, f, phi, Fs);
[Sp,f_sp,t_sp] = spectrogram(s,w,overlap,nfft,Fs);
tfr = Sp.*conj(Sp);
plot_tfr_spec(t_sp,f_sp,tfr,t,s);

%Conservations of frequency shifts
% Change the value of f and observe how the frequency location of the Gabor 
% function changes and how the corresponding time-frequency representation 
% changes. Note the correspondence.
f=370;
t0 = 0.5;
[s,t] = tf_gabor(t0, sigma, T, f, phi, Fs);
[Sp,f_sp,t_sp] = spectrogram(s,w,overlap,nfft,Fs);
tfr = Sp.*conj(Sp);
plot_tfr_spec(t_sp,f_sp,tfr,t,s);

%Cross-terms
% To get some intuition about the structure of cross-terms in the spectrogram, 
% and how they depend on the parameters, we will use two Gabor function. 
% Try changing the settings below, one at the time:
% - time position of the first structure,
% - frequency position of the second structure,
% - length of the window (the nfft parameter) 
% Observe what happens when the structures get closer 
t1=0.44;
f1=250;
[s1,~] = tf_gabor(t1, sigma, T, f1, phi, Fs);

t2=0.5;
f2=230;
[s2,t] = tf_gabor(t0, sigma, T, f2, phi, Fs);

nfft=128;
w = hamming(nfft);
overlap = nfft-1;

s = s1 + s2;
[Sp,f_sp,t_sp] = spectrogram(s,w,overlap,nfft,Fs);
tfr = Sp.*conj(Sp);
plot_tfr_spec(t_sp,f_sp,tfr,t,s);

