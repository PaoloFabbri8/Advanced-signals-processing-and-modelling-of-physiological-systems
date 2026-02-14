% Exerise 1
%1. Generate continuous-like sine waves with 1 s duration (you can approximate
% continuous time with a 1 ms time resolution) at the frequencies of [10, 20, 30,40, 50, 90, 80, 70, 60] Hz, with phase = pi/4.
% 2. Obtain the sampled versions of these sine waves using a sampling frequency 
% Fs = 100 Hz. Display the sample points superimposed to the original signals or in a separate figure.
dt = 0.001;
t = 0:dt:1;
freq = [10, 20, 30, 40, 50, 90, 80, 70, 60];
phi = 0;

Fs = 100;           % frequenza di campionamento
Ts = 1/Fs;          % intervallo di campionamento
t_sample = 0:Ts:1;

figure
grid on
for i = 1:length(freq)
    subplot(length(freq), 1, i);
    y = sin(2*pi*freq(i)*t + phi);
    plot(t, y, 'LineWidth', 1.5);

    hold on
    y_sample = sin(2*pi*freq(i)*t_sample + phi);
    plot(t_sample, y_sample, 'LineWidth', 1.5);
    
    hold off
    grid on
    title(sprintf('Frequenza = %d Hz', freq(i)));
    xlabel('Tempo [s]');
    ylabel('Ampiezza');
    legend('Segnale continuo', 'Campioni', 'Location', 'best');
end


% Questions:
% 1. What happens to the signals with frequencies > Fs/2 when they are sampled at Fs?
% It happen aliasing that transform high frequencies into low frequencies

% 2. Do they look like any of the signals with lower frequencies?
%Yes because they are reflected toward low frequencies

% 3. Can you find a general rule for the phenomenon you observe?​
% To avoid aliasing: Fs >= 2*Fmax

% 4. Tricky part: look at the phase. Is it equal in similar signals? 
% What happen to the signal at 50 Hz (i.e., the one matching exactly Fs/2), if you put the phase to 0?
% Yes èhase is like reflect and specular for some phases like 90-10
% It becomes flat