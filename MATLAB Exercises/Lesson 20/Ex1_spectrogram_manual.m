%%%%%%% Manual construction of the spectrogram

% Demonstration of the construction of spectrogram.
% Manual calculations needed to construct a spectrogram.
% 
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

% 2. Create a Hamming window of length len samples to window the signal
len = 500; % lenght of the window: see how changes in this parameter affects the spectrogram
w = hamming(len)';% type of window

% Plot the Hamming window
figure(2);
set(gcf,'Color','w');
plot(w);
xlabel('Time [samples]')

% 3. Construction of the spectrogram:
% In the loop below, the following operations are performed: 
% a. consecutive fragments of the signal are cut, 
% b. the fragments are windowed, 
% c. the periodogram of each windowed fragment is computed 
% In the animation, the window in currently considered position 
% is plotted in magenta, and the windowed signal is plotted in red. 
% The obtained spectrum is accumulated in the array Pxx.
deltat=0.2; % step of advancement for the calculation of the spectra
t0 = 0:deltat:3.7; % these times (in seconds) indicate the instants we window the signal
Pxx= zeros(length(t0), len/2+1);% two-dimensional matrix that stores individual spectra

figure('Visible','on');
set(gcf,'Color','w');
for idx = 1:length(t0)
    % cut and window the signal
    t0_ind = 1+ceil(t0(idx)*Fs);% times should be expressed in samples
    
    % a. cut fragments
    sig_cut = s(t0_ind:t0_ind+len-1);
    
    % b. windowed fragments
    win_sig = w.* sig_cut;
    t_local = t(t0_ind:t0_ind+len-1);
    
    % c. compute the periodogram of the cut
    [pxx,f]=periodogram(sig_cut,w/norm(w),len,Fs);
    Pxx(idx,:) = pxx;
    
    subplot(2,1,1) % plot the signal and currently analysed fragment
    plot(t,s);
    hold on
    plot(t_local, win_sig,'r');
    plot(t_local, w,'m','LineWidth',2)
    hold off
    xlabel('Time');
    ylabel('Amplitude');
    
    subplot(2,1,2) % plot the Pxx
    ribbon(f,Pxx');
    set(gca,'XTickLabel',[0,1,2,3,4])
    xlabel('Time');
    ylabel('Frequency');
    zlabel('Power density')
    ylim([0,50])
    set(gca,'View',[24, 68]);
    title('Pxx')
    pause(0.2)
end

drawnow