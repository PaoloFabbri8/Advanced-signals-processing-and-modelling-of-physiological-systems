% Exercise 3

% 1. Construct:
% - a high-pass filter of order 16, with cut-off frequency of 5 Hz (sampling rate of 128 Hz);
% - a band-pass filter of order 20, with frequency band [8, 14] Hz (sampling rate of 128 Hz).

n_high = 16;
fc_high = 5;
fs_high = 128;
fn_high = fs_high/2;
Wn_high = fc_high/fn_high;
b_high = fir1(n_high, Wn_high, 'high');

n_pass = 20;
fc_pass = [8,14];
fs_pass = 128;
fn_pass = fs_pass/2;
Wn_pass = fc_pass/fn_pass;
b_pass = fir1(n_pass, Wn_pass, 'bandpass');

% 2. Calculate magnitude response (in decibel) and group delay of the two filters.

[h_high,w_high] = freqz(b_high, 1, 512, fs_high);
[grpdelay_high, w_high_gd] = grpdelay(b_high, 1, 512, fs_high);


[h_pass,w_pass] = freqz(b_pass, 1, 512, fs_pass);
[grpdelay_pass, w_pass_gd] = grpdelay(b_pass, 1, 512, fs_pass);

figure
subplot(4,1,1)
plot(w_high, 20*log10(abs(h_high)))
title('Magnitude Response (dB)')
xlabel('Frequency (Hz)')
ylabel('Magnitude (dB)')

subplot(4,1,2)
plot(w_high_gd, grpdelay_high)
title('Group Delay')
xlabel('Frequency (Hz)')
ylabel('Samples')
hold off


subplot(4,1,3)
plot(w_pass, 20*log10(abs(h_pass)))
title('Magnitude Response (dB)')
xlabel('Frequency (Hz)')
ylabel('Magnitude (dB)')

subplot(4,1,4)
plot(w_pass_gd, grpdelay_pass)
title('Group Delay')
xlabel('Frequency (Hz)')
ylabel('Samples')


% 3. Apply the two filters to sinus waves in the pass-band and stop-band to see the effects of the two filters.

fs = 128;          
t = 0:1/fs:1-1/fs; 

freq_test = [2 5 10 20];  

x_test = cell(length(freq_test),1);
y_hp = cell(length(freq_test),1);
y_bp = cell(length(freq_test),1);

for i = 1:length(freq_test)
    x_test{i} = sin(2*pi*freq_test(i)*t);       
    y_hp{i} = filter(b_high, 1, x_test{i});     
    y_bp{i} = filter(b_pass, 1, x_test{i});     
end

figure
for i = 1:length(freq_test)
    subplot(length(freq_test),1,i)
    plot(t, x_test{i}, 'k','LineWidth',1.2); hold on
    plot(t, y_hp{i}, 'b','LineWidth',1.2);
    plot(t, y_bp{i}, 'r','LineWidth',1.2);
    hold off
    title(['Sinusoid at f = ' num2str(freq_test(i)) ' Hz'])
    xlabel('Time [s]')
    ylabel('Amplitude')
    legend('Original','High-pass','Band-pass')
    grid on
end

% 4. Construct a wave of 1 s duration, composed of sinus waves with: A = 5 and f = 2 Hz, f = 7 Hz, and f = 20 Hz; 
% filter it with the two filters and look at the results in the time and frequency domains 
% (calculate the magnitude of the FFT of the original and filtered signals).

fs = 128;          
t = 0:1/fs:1-1/fs;  

A = 5;             
f_components = [2 7 20];  
x = A*sin(2*pi*f_components(1)*t) + ...
    A*sin(2*pi*f_components(2)*t) + ...
    A*sin(2*pi*f_components(3)*t);

y_hp = filter(b_high, 1, x);  
y_bp = filter(b_pass, 1, x);

figure
subplot(3,1,1)
plot(t, x,'k','LineWidth',1.2)
title('Original Signal')
xlabel('Time [s]')
ylabel('Amplitude')
grid on

subplot(3,1,2)
plot(t, y_hp,'b','LineWidth',1.2)
title('High-pass Filtered')
xlabel('Time [s]')
ylabel('Amplitude')
grid on

subplot(3,1,3)
plot(t, y_bp,'r','LineWidth',1.2)
title('Band-pass Filtered')
xlabel('Time [s]')
ylabel('Amplitude')
grid on


N = length(x);
f_axis = (0:N-1)*(fs/N);  

X = fft(x);
Y_hp = fft(y_hp);
Y_bp = fft(y_bp);

figure
plot(f_axis, abs(X)/N,'k','LineWidth',1.5); hold on
plot(f_axis, abs(Y_hp)/N,'b','LineWidth',1.5)
plot(f_axis, abs(Y_bp)/N,'r','LineWidth',1.5)
xlabel('Frequency [Hz]')
ylabel('Magnitude')
title('Magnitude Spectrum')
legend('Original','High-pass','Band-pass')
grid on
xlim([0 fs/2])  