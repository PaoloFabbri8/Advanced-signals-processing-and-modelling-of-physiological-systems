close all;
clear all;

% Computation of the coherence and phase function of EEG signals

% Load of the first signal and generation of the second one
load('EEG_alpha.mat');%
lagsamples = -5; % Lag between the signals in samples (negative value for anticipated signals)
deltat=lagsamples/Fs; % corresponding time shift
noise_factor = 0; % noise amplification factor: 0, no noise added; 
% >0, progressively higher noise levels

idx_t0 = 80;% starting point of the first signal
idx_t1 = idx_t0+lagsamples;% starting point of the second signal 
len = 4000;% length of the two signals
x = data(1,idx_t0:idx_t0+len);
% Generation of the second signal
y = data(1,idx_t1:idx_t1+len); % translated version of x
y = y + noise_factor*std(y)*randn(size(y)); % addition of normally-distributed noise to the signal

dt=1/Fs;
t = 0:dt:(dt)*(length(x)-1);

% you can zoom to better see the two signals
figure()
set(gcf,'Color','w');
plot(t,x);hold on; 
plot(t,y);hold off
legend('x','y')
xlabel('time (s)')
title('Signals x and y');

% Computation of auto and cross spectra by the function:
%[pxy, f] = cpsd(sig1, sig2, window, noverlap, f, Fs); 
[S_xx, ~] = cpsd(x,x,hamming(32),0,[],Fs);
[S_yy, ~] = cpsd(y,y,hamming(32),0,[],Fs);
[S_xy, f] = cpsd(x,y,hamming(32),0,[],Fs);

figure()
set(gcf,'Color','w');
subplot(311)
plot(f, abs(S_xx),'b')
axis tight
xlabel('Frequency Hz')
title('Auto spectrum S_{xx}')

subplot(312)
plot(f, abs(S_yy),'r')
axis tight
xlabel('Frequency Hz')
title('Auto spectrum S_{yy}')

subplot(313)
plot(f, abs(S_xy),'g')
axis tight
xlabel('Frequency Hz')
title('Cross spectrum S_{xy}')

%Calculation of the coherence
g_xy = (S_xy)./sqrt(S_xx.*S_yy);
phi = unwrap(angle(g_xy));
% magnitude square coherence
Gxy = (abs(S_xy)).^2./(S_xx.*S_yy);

figure()
set(gcf,'Color','w');
subplot(2,1,1)
plot(f,Gxy); hold on
%axis tight
set(gca,'YLim',[0 1]);
xlabel('Frequency [Hz]')
title('Magnitude-squared coherence')

subplot(2,1,2)
plot(f, phi); hold on
axis tight
xlabel('Frequency [Hz]')
title('Phase of coherence')

% We can observe a peak in the coherence corresponding to the alpha (~10Hz) peak in the spectra. 
% Also, the phase has a plateau in this range of frequencies. We mark this range of frequencies with a gray rectangle.
[pks,locs,w,prom] = findpeaks(Gxy); % identify the peaks of the coherence function
% together with their location, width, and prominence
[p, i] = max(pks);
idx_peak = floor(locs(i)-w(i)/2:locs(i)+w(i)/2);
x1 = f(floor(locs(i)-w(i)/2));
x2 = f(floor(locs(i)+w(i)/2));

subplot(2,1,1)
y1 = 0;
y2 =  1;
patch([x1, x2, x2, x1],[y1,y1,y2,y2],[0 0 0],'FaceAlpha',0.2); 

subplot(2,1,2)
y1 = min(phi);
y2 = max(phi);
patch([x1, x2, x2, x1],[y1,y1,y2,y2],[0 0 0],'FaceAlpha',0.2); 

%We can convert the mean phase into an estimate of the delay between the signals.
f_peak = f(locs(i));% frequency corresponding to the maximal coherence
tau = mean(phi(idx_peak));% average phase in the considered interval
dtau = - tau / (2*pi*f_peak);% estimated time shift
%%% comparison of actual time shift and estimated
deltat
dtau