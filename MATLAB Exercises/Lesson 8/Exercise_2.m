% MatLab Exercise 2: Effect of filter order

%1. Construct the low-pass filters with cut-off frequency of 40 Hz (at a sampling rate of 256 Hz), 
% considering different filter orders (from 20 to 70 to 120).

fc = 40;
fs = 256;
n = [20,70,120];
fn = fs/2;
Wn = fc/fn;

b = cell(length(n),1);

for i = 1:length(n)
    b{i} = fir1(n(i), Wn, "low");
end

% 2. Calculate magnitude response (in decibel) and group delay for the three orders and compare the response curves.
figure

subplot(2,1,1)
hold on
for i = 1:length(n)
    [h,w] = freqz(b{i}, 1, 512, fs); 
    plot(w, 20*log10(abs(h)))
    title('Magnitude Response (dB)')
    xlabel('Frequency (Hz)')
    ylabel('Magnitude (dB)')
end
hold off
legend('Order 20','Order 70','Order 120')

subplot(2,1,2)
hold on
for i = 1:length(n)
    [gd, w] = grpdelay(b{i}, 1, 512, fs);
    plot(w, gd)
    title('Group Delay')
    xlabel('Frequency (Hz)')
    ylabel('Samples')
end
hold off
legend('Order 20','Order 70','Order 120')
grid on



% 3. Apply the three filters to sinus waves (with zero-padding) with frequencies close to the cut-frequency 
% (from 35 to 65 Hz in ) and compare the results obtained with the different filters.

fs = 256;
t = 0:1/fs:1-1/fs;  
f_test = 35:5:65; 


Npad = max(n);
x_pad = cell(length(f_test),1);

for i = 1:length(f_test)
    x_pad{i} = [sin(2*pi*f_test(i)*t), zeros(1,Npad)];
end

y = cell(length(f_test), length(n));  
for i = 1:length(f_test)
    for j = 1:length(n)
        y{i,j} = filter(b{j}, 1, x_pad{i});
    end
end

figure
for i = 1:length(f_test)
    subplot(length(f_test),1,i)
    hold on
    for j = 1:length(n)
        plot(0:length(y{i,j})-1, y{i,j})
    end
    hold off
    title(['Filtered sine wave at f = ' num2str(f_test(i)) ' Hz'])
    xlabel('Samples')
    ylabel('Amplitude')
    legend('Order 20','Order 70','Order 120')
end
