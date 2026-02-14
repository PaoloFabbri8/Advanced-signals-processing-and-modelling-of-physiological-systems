% 1. Construct from scratch a causal (i.e., window before the point) and a noncausal 
% (i.e., centered symmetric window around the point) moving average filter with a variable window win.

x = sin(2*pi*(0:0.01:1));  
win = 5;                  

% CAUSAL FILTER: uses only past and present samples → implementable in real-time
h_causal = ones(1, win)/win;        
y_causal = filter(h_causal, 1, x);  

% NON-CAUSAL FILTER: uses past, present AND future samples → only for offline analysis
h_noncausal = ones(1, win)/win;  
y_noncausal = conv(x, h_noncausal, 'same');

figure
plot(x, 'k', 'LineWidth', 1.2); hold on
plot(y_causal, 'b', 'LineWidth', 1.5)
plot(y_noncausal, 'r', 'LineWidth', 1.5)
legend('Original', 'Causal MA', 'Non-causal MA')
title('Moving Average Filter')
grid on


% 2. Apply the filter to a sinus wave signal (A=10; f=2 Hz; Fs = 256 Hz) corrupted by uniform noise (A=2), 
% and compare the filtered signals obtained when:
% - enlarging the window win;
% - using causal or non-causal version of the signal.

A = 10; 
f = 2; 
Fs = 256;
Ts = 1/Fs;
t = 0:Ts:1;

x = A*sin(2*pi*f*t) + 2*rand(size(t));

win1 = 5;
win2 = 15;
win3 = 30;

% Apply causal filter with different windows
h1 = ones(1, win1)/win1;
y_causal_5 = filter(h1, 1, x);

h2 = ones(1, win2)/win2;
y_causal_15 = filter(h2, 1, x);

h3 = ones(1, win3)/win3;
y_causal_30 = filter(h3, 1, x);

figure;
plot(t, x, 'k', 'DisplayName', 'Noisy signal');
hold on;
plot(t, A*sin(2*pi*f*t), 'b--', 'DisplayName', 'Original signal');
plot(t, y_causal_5, 'r', 'DisplayName', ['Filtered (win=' num2str(win1) ')']);
plot(t, y_causal_15, 'g', 'DisplayName', ['Filtered (win=' num2str(win2) ')']);
plot(t, y_causal_30, 'm', 'DisplayName', ['Filtered (win=' num2str(win3) ')']);
legend;
title('Effect of window size (causal filter)');
xlabel('Time [s]');
ylabel('Amplitude');

% Causal vs non-causal
win = 15;
h_causal = ones(1, win)/win;
h_noncausal = ones(1, win)/win;

y_causal = filter(h_causal, 1, x);
y_noncausal = conv(x, h_noncausal, 'same');

figure;
plot(t, x, 'k', 'DisplayName', 'Noisy signal');
hold on;
plot(t, A*sin(2*pi*f*t), 'b--', 'DisplayName', 'Original signal');
plot(t, y_causal, 'r', 'DisplayName', 'Causal filter');
plot(t, y_noncausal, 'g', 'DisplayName', 'Non-causal filter');
legend;
title(['Causal vs Non-causal (win=' num2str(win) ')']);
xlabel('Time [s]');
ylabel('Amplitude');

% Trade-off: large window → less noise but more "flattened" signal and increased delay


% Causal vs non-causal
win = 15;
y_causal = moving_average(x, win, 'causal');
y_noncausal = moving_average(x, win, 'non-causal');

figure;
plot(t, x, 'k', 'DisplayName', 'Noisy signal');
hold on;
plot(t, A*sin(2*pi*f*t), 'b--', 'DisplayName', 'Original signal');
plot(t, y_causal, 'r', 'DisplayName', 'Causal filter');
plot(t, y_noncausal, 'g', 'DisplayName', 'Non-causal filter');
legend;
title(['Causal vs Non-causal (win=' num2str(win) ')']);
xlabel('Time [s]');
ylabel('Amplitude');


% 3. Calculate the magnitude and phase response of the causal filter at changing window win.

Fs = 256;  % Sampling frequency

windows = [5, 15, 30];

figure;
subplot(2,1,1)  
hold on;
for win = windows
    h_causal = ones(1, win)/win;
    
    [h, w] = freqz(h_causal, 1, 1024, Fs);

    plot(w, 20*log10(abs(h)), 'DisplayName', ['win = ' num2str(win)]);
end
xlabel('Frequency [Hz]');
ylabel('Magnitude [dB]');
title('Magnitude Response - Causal Moving Average Filter');
legend('Location', 'best');


subplot(2,1,2)
hold on;
for win = windows
    h_causal = ones(1, win)/win;
    
    [h, w] = freqz(h_causal, 1, 1024, Fs);
    
    plot(w, angle(h)*180/pi, 'DisplayName', ['win = ' num2str(win)]);
end
xlabel('Frequency [Hz]');
ylabel('Phase [degrees]');
title('Phase Response - Causal Moving Average Filter');
legend('Location', 'best');