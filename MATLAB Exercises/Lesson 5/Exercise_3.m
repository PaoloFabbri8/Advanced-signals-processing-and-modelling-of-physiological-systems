% Exercise 3: Periodic waves and Graphs
% 1. Create a vector of times going from 0 to 1 s, with time intervals of 1 ms.
dt = 0.001;           
t = 0:dt:1; % time vector

% 2. Create two periodic signals (sine or cosine) with frequencies of 10 Hz and 20 Hz, 
% respectively (use the time vector in 1 to calculate the signal values).
f1 = 10;              
f2 = 20;               
signal1 = sin(2*pi*f1*t);
signal2 = sin(2*pi*f2*t);

% 3. Display the two signals on the same plot (with different colours, use plot command and 
% set the properties), or on two different subplots (look for subplot command).
% 4. In the first case, add a legend (use legend command) to the graph, naming the two
% periodic signals as «10 Hz signal» and «20 Hz signal».
figure;
plot(t, signal1, 'b', 'LineWidth', 1.5); hold on
plot(t, signal2, 'r', 'LineWidth', 1.5);
xlabel("Time(ms)")
ylabel("Signals")
title('10 Hz and 20 Hz Sine Signals');
legend('10 Hz signal', '20 Hz signal');
grid on;

% 5. Make the amplitude, frequency, and phase of the sine wave controllable and plot the value
% for different parameters.
function y = waves(t, amplitude, frequency, phase);
dt = 0.001;           
t = 0:dt:1;
y = amplitude * sin(2*pi*frequency*t + phase);

figure;
plot(t, y, 'LineWidth', 1.5);
xlabel('Time [s]');
ylabel('Amplitude');
title(sprintf('Sine wave: A=%.1f, f=%.1f Hz, phi=%.2f rad', amplitude,frequency,phase));
grid on;
end

y1 = waves(t, 2, 10, pi/4);
y2 = waves(t, 3, 15, pi/2);
y3 = waves(t, 1, 5, 0);

% 6. Use loops to generate sine functions of increasing amplitude (1 to 5 with increment of 1)
% and display them in the same plot; do the same for increasing frequencies (5 to 15 Hz with
% increment of 5); do the same for increasing phase values (pi/4 to pi with increment of pi/4);

% increasing amplitude
figure
hold on
for A = 1:5
    y = A * sin(2*pi*10*t + pi/2);   
    plot(t, y, 'LineWidth', 1, 'DisplayName', sprintf('A=%d', A));
end

% increasing frequencies
figure
hold on
for f = 1:5
    y = 2 * sin(2*pi*f*t + pi/2);   
    plot(t, y, 'LineWidth', 1, 'DisplayName', sprintf('f=%d', f));
end

% increasing phase
figure
hold on
for phi = 1:5
    y = 2 * sin(2*pi*10*t+ phi);   
    plot(t, y, 'LineWidth', 1, 'DisplayName', sprintf('phase=%d', phi));
end

% 7. Add random noise of increasing amplitude (0 to 2 with increment 0.5) to a sine wave of 
% frequency 10 Hz and amplitude of 5, display the results in different subplots.

y = 5 * sin(2*pi*10*t);
noiseLevels = 0:0.5:2;   

figure;
for i = 1:length(noiseLevels)
    noiseAmp = noiseLevels(i);
    noisySignal = y + noiseAmp * randn(size(t))
    subplot(length(noiseLevels), 1, i);
    plot(t, noisySignal, 'LineWidth', 1.5);
    title(sprintf('Noisy Signal with Amplitude %.1f', noiseAmp));
    xlabel('Time [s]');
    ylabel('Amplitude');
    grid on;
end