% MatLab Exercise 1: Low-pass FIR

%1. Construct a low-pass FIR filter of the order 20, a sampling rate of 256 Hz, the cut-off frequency of 40 Hz.
fs = 256; %sampling rate 
fn = fs/2; %normalized on nyquist
fc = 40; %cut-off frequency
Wn = fc/fn; %cut frequency normalized on Nyquist
n = 20; %Filter order

% 2. Define the design requirements and estimate the filter coefficients with fir1.
% Design a low-pass FIR filter using the specified parameters
b = fir1(n, Wn); %Coefficients of the filter
disp("coefficients:")
disp(b)

% 3. Compute and plot the filter characteristics: magnitude response (freqz), group delay (grpdelay), impulse response (impz), and step response (stepz).
% Frequency response
[h,w] = freqz(b, 1, 512, fs); 

% Group delay
grpdelay(b, 1, 512, fs)

% Impulse response
impz(b, 1)

% Step response
stepz(b, 1)

% 4. For the magnitude response, display the results also in decibels (if you work on themagnitude, instead of power, 
% the transform is obtained by 20*log10(magnitude)).
% Plot magnitude response in dB
figure;
plot(w, 20*log10(abs(h)))
title('Magnitude Response (dB)')
xlabel('Frequency (Hz)')
ylabel('Magnitude (dB)')
grid on

% 5. Apply the filter to an impulse and a step signal, and compare the original and filtered signals.
% Impulse signal
x_imp = [1, zeros(1, 99)]; % Impulse at n=0
y_imp = filter(b, 1, x_imp); % Filtered impulse

% Step signal
N = 100; % lunghezza del segnale
x_step = [zeros(1, N/2), ones(1, N/2)];
y_step = filter(b, 1, x_step); % Filtered step


% Plot comparison: impulse
figure;
subplot(2,1,1);
stem(x_imp)
title('Original Impulse')
xlabel('Samples'); ylabel('Amplitude');

subplot(2,1,2);
stem(y_imp)
title('Filtered Impulse')
xlabel('Samples'); ylabel('Amplitude');

% Plot comparison: step
figure;
subplot(2,1,1);
plot(x_step)
title('Original Step')
xlabel('Samples'); ylabel('Amplitude');

subplot(2,1,2);
plot(y_step)
title('Filtered Step')
xlabel('Samples'); ylabel('Amplitude');

% 6. Apply the filter to sine wave impulses (duration of 0.2 s in a signal of 0.5 s, i.e., 
% zeropaddingat the beginning and end) with frequencies well within the pass-band (e.g., 10Hz) 
% or beyond the pass-band (e.g., 60 Hz), and compare the original and filtered signals.
t_total = 0.5; % total duration (s)

t = 0:1/fs:t_total-1/fs; % time vector. t contiene tutti i punti nel tempo in cui avremo un campione del segnale
N = length(t); 
% N = numero totale di campioni nel segnale.
% Serve per calcolare quanti campioni saranno attivi (la sinusoide) e quanti saranno zero.

dur = 0.2; 
samples_active = round(dur * fs);
% numero di campioni effettivi della sinusoide
% Serve per costruire la finestra di "accensione" della sinusoide

% Creiamo il burst semplice: zeri prima, sinusoide, zeri dopo
window = zeros(1,N);       % inizialmente tutto zero
start_idx = round(N/2 - samples_active/2);   % inizio del burst al centro
end_idx = start_idx + samples_active - 1;   % fine del burst

% Sine waves
window(start_idx:end_idx) = sin(2*pi*10*t(start_idx:end_idx));
x10 = window;
% generiamo un'onda sinusoidale con frequenza 10 Hz 10 Hz, inside pass-band

window(start_idx:end_idx) = sin(2*pi*60*t(start_idx:end_idx));
x60 = window;
% generiamo un'onda sinusoidale con frequenza 60 Hz. 60 Hz, outside pass-band

% Apply filter
y10 = filter(b, 1, x10);
y60 = filter(b, 1, x60);

% plot comparison: 10Hz
figure;
plot(t, x10, 'b', t, y10, 'r')
title('Burst 10 Hz: Original vs Filtered')
xlabel('Time[s]'); ylabel('Amplitude');
grid on;

% plot comparison: 60Hz
figure;
plot(t, x60, 'b', t, y60, 'r')
title('Burst 60 Hz: Original vs Filtered')
xlabel('Time[s]'); ylabel('Amplitude');
grid on;

% 7. Try to synchronize the filtered signals with the original ones.
delay = n/2;  % ordine del filtro / 2
y10_sync = [y10(delay+1:end), zeros(1, delay)];  % sposto indietro
y60_sync = [y60(delay+1:end), zeros(1, delay)];

figure;
plot(t, x10, 'b', t, y10_sync, 'r');
legend('Originale','Filtrato sincronizzato');
xlabel('Tempo [s]'); ylabel('Ampiezza');
title('Burst 10 Hz: Originale vs Filtrato sincronizzato');
grid on;

figure;
plot(t, x60, 'b', t, y60_sync, 'r');
legend('Originale','Filtrato sincronizzato');
xlabel('Tempo [s]'); ylabel('Ampiezza');
title('Burst 60 Hz: Originale vs Filtrato sincronizzato');
grid on;


