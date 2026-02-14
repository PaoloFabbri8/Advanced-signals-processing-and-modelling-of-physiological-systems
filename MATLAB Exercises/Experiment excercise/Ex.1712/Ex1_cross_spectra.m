close all;
clear all;

% Cross spectra of sinusoid signals
% Generation of two noisy sinusoids, oscillating at frequency f1 and f2, 
% sampled at Fs,with duration of T seconds. 
% Gaussian noise can be separately added to the two sinusoids 
% with amplitudes An1 and An2.

% Characteristics of the two sinusoids
Fs = 128;% sampling frequency
f1 = 10;% frequency of the first sinusoid
f2 = 10;% frequency of the second sinusoid
phi_y = pi/3;% phase shift between sinusoids
T = 5; % duration in seconds

%generation of the pure sinusoids
t = 0:1/Fs:T-1/Fs;
s1 = sin(2*pi* f1 *t);
s2 = sin(2*pi* f2 *t - phi_y);

figure()
set(gcf,'Color','w');

subplot(3,3,1:3)
plot(t,s1,t,s2)
xlabel('Time [s]')
title('Pure sinusoids')

% Addition of noise to create more realistic signals
An1 = 0.5;% noise amplitude of the first sinusoid
An2 = 0.5;% noise amplitude of the second sinusoid
%rng(123456789) % for reproducible runs
x = s1 + An1*randn(size(t));
y = s2 + An2*randn(size(t));

subplot(3,3,4:6)
plot(t,x,'b'); hold on
plot(t,y,'r')
xlabel('Time [s]')
title('Signals x and y - noisy sinusoids')

subplot(337)
[S_xx, f] = cpsd(x,x,hamming(32),0,[],Fs);
plot(f, abs(S_xx),'b')
xlabel('Frequency Hz')
title('Auto spectrum S_{xx}')

subplot(338)
[S_yy, f] = cpsd(y,y,hamming(32),0,[],Fs);
plot(f, abs(S_yy),'r')
xlabel('Frequency Hz')
title('Auto spectrum S_{yy}')

subplot(339)
[S_xy, f] = cpsd(x,y,hamming(256),128,[],Fs);
plot(f, abs(S_xy),'g')
xlabel('Frequency Hz')
title('Cross spectrum S_{xy}')
%rng('default')
