% Construction and Analysis of the Scalogram
close all;
clear all;

% Here we consider the time-frequency representation by Morlet functions
% We use Gabor functions as a toy model to build the test signals. 
% Parameters of the test signal: 
Fs = 1000;% Fs: sampling frequency in Hz.
T = 1;% T: duration of the generated signal in seconds,
phi =0;% phi: phase in radians,
sigma=0.0125;% sigma - width of the envelope in seconds,
f = 150;% f: frequency of oscillations in Hz

% Scalogram parametres
% The tf_cwt function in the accompanying toolbox computes 
% the time-frequency representation called scalogram using the Morlet wavelet. 
% This wavelet is characterized by a single parameter, 
% and is obtained by scaling and shifting the mother wavelet
% Try to plot this wavelet for different values of w and M
w = 7; % parameter characterizing the Morlet function: 
% see how different values change the shape of the wavelet
M = 1000;
psi = tf_morlet(M,w);
figure();
set(gcf,'Color','w');
plot(real(psi))

%Let's plot this wavelet for a few values of scaling factor:
w = 5;
Fs = 1000;
M = w*2*Fs;
t = -w:1/Fs:w-1/Fs;
figure();
set(gcf,'Color','w');
for s = 1:5
    psi = tf_morlet(M,w,s);
    subplot(5,2,2*s-1)
    plot(t,real(psi))
    xlim([-max(t)/2, max(t)/2])
    ylabel(['s = ',num2str(s),'          '],'Rotation',0)
    if s==1
        title('Time course of the real part')
    end
    
    subplot(5,2,2*s)  
    [Pxx,F] = periodogram(real(psi),hann(M),M,Fs);
    plot(F,Pxx)
    xlim([0,7])
    if s==1
        title('Power density')
    end
    if s==5
    xlabel('Frequency [Hz]')
    end
    
end

% Construction of the scalogram 
% Conceptually, we can think of CWT as scanning of the signal 
% using scaled versions of the mother wavelet. 
% For each frequency (scale) of the waveform, and at each position in time, 
% the inner product is computed, and its value is plotted 
% in the time-frequency map. 
% The animation below shows this idea. 

% The test signal is a linear chirp sampled at 1000 Hz, lasting for 4 s.
Fs = 1000;
T = 4;
t = 0:1/Fs:T-1/Fs;
sig = sin(2*pi*t.* (5*t +5));

t0 = 0:0.2:3.9;
f0 = 10:10:50;

Pxx= zeros(length(t0),length(f0));

figure('Visible','on')
ax_wave = axes('Position',[0.1 0.3 0.17 0.6]);

ax_scalo = axes('Position',[0.3 0.3 0.6 0.6]);
ax_signal = axes('Position',[0.3 0.1 0.6 0.15]);

w = 7;
M = w*2*Fs;   
for freq = 1:length(f0)
    s = f0(freq);
    psi = tf_morlet(M,w,s); % wavelet with the center frequency = freq
    plot(ax_wave,10*real(psi(M/2-Fs/2:M/2+Fs/2))+ s,'r' );
    ylim(ax_wave,[5,55])
    title(ax_wave,{'Waveform';  'at current scale'})
    ylabel(ax_wave,'Frequency')
    pause(0.1)
    for T_idx = 1:length(t0)
        waveform = zeros(size(t));
        waveform = waveform + (psi(M/2- floor(t0(T_idx)*Fs):M/2-floor(t0(T_idx)*Fs)+length(t)-1)); 
        plot(ax_signal, t,sig, t, real(waveform))
        xlabel(ax_signal,'Signal and the waveform in the current time position');
        waveform = waveform/norm(waveform);
        Pxx(T_idx,freq) = abs(sum(waveform.*sig));
        imagesc(ax_scalo,t0,f0, Pxx',[0,8]);
        set(ax_scalo, 'Ydir','Normal');
        set(ax_scalo,'XTickLabel',[]);
        set(ax_scalo,'YTickLabel',[]);
        xlabel(ax_scalo, 'Time');
        ylabel(ax_scalo, 'Frequency');
        title(ax_scalo,'Power density');  
        pause(0.2)
    end
end

% The scanning corresponds to convolution operation. 
% Practical computation uses the property that the convolution in time domain 
% corresponds to a multiplication in the frequency domain. 
% This approach is implemented in the function tf_cwt.m. 

% Now, let's see the basic properties of CWT and scalograms.
% Conservation of time shifts
% Change the value of t0 and observe how the time location of the Gabor function 
% changes and how the corresponding time-frequency representation changes. 
% Note the correspondence.
MinF=1;
MaxF=100;
Fs=200;
T=1;
sigma=0.05;
w=7;
f0=30;
t0=0.5;
phi=0;
[s,~] = tf_gabor(t0, sigma, T, f0, phi, Fs);
[tfr,f,t] = tf_cwt(s,MinF,MaxF,Fs,w);
plot_tfr(t,f,tfr,s);

% Conservations of frequency shifts
% Change the value of f0 and observe how the frequency location 
% of the Gabor function changes and how the corresponding time-frequency 
% representation changes. 
% Note the correspondence, and the changes of spread in time and frequency.
t0=0.5;
f0=25;
[s,~] = tf_gabor(t0, sigma, T, f0, phi, Fs);
[tfr,f,t] = tf_cwt(hilbert(s),MinF,MaxF,Fs,w);
plot_tfr(t,f,tfr,s);

% Cross-terms
% To get some intuition about the structure of cross-terms in the scalogram, 
% and how they depend on the parameters, we will use two Gabor function. 
% Try changing the settings below, one at the time
% (time position and frequency positions, and parameter w)
% Observe what happens between the structures when they get closer:
Fs=1000;
MinF=10;
MaxF=400;
t1=0.62;
f1=250;
[s1,~] = tf_gabor(t1, sigma, T, f1, phi, Fs);

t2 = 0.5;
f2=230;
[s2,~] = tf_gabor(t2, sigma, T, f2, phi, Fs);

w = 13;
s = s1 + s2;
[tfr,f,t] = tf_cwt(hilbert(s),MinF,MaxF,Fs,w);
plot_tfr(t,f,tfr,s);
