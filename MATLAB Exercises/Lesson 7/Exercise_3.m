% Exercise 3
% 1. Generate sinusoids with a length of 1s sampled at 32 Hz and frequencies of 1, 10, 16, and 0 Hz.
T = 1;
fs = 32;
Ts = 1/fs;
t = 0:Ts:T-Ts;
frequencies = [0, 1, 10, 16]; 

sinusoids = zeros(length(frequencies), length(t)); % Preallocate sinusoids array
for i = 1:length(frequencies)
    sinusoids(i, :) = sin(2*pi*frequencies(i)*t); 
end


% 2. For these sinusoids, compute the FFTs and plot both the signals and the magnitude of the obtained coefficients.

N = size(sinusoids, 2);         
coef = zeros(length(frequencies), N);

for k = 1:length(frequencies)
    coef(k, :) = fft(sinusoids(k, :));
end

figure
for k = 1:length(frequencies)
    subplot(2, length(frequencies), k)
    plot(t, sinusoids(k,:))
    title(['Signal f = ' num2str(frequencies(k)) ' Hz'])
    xlabel('Time [s]')
    ylabel('Amplitude')
    
    subplot(2, length(frequencies), k+length(frequencies))
    stem(0:N-1, abs(coef(k,:)))
    title(['FFT f = ' num2str(frequencies(k)) ' Hz'])
    xlabel('Frequency bin')
    ylabel('Magnitude')
end


% 3. What do the charts look like?
%The FFT peaks align perfectly with the input frequencies, showing the expected symmetry for real signals. 
% However, the 16 Hz case exhibits significant distortion and leakage because it hits the Nyquist limit, 
% where sampling becomes unstable

% 4. Is something special going on for the 0 and 16Hz frequencies?


% 5. In these extreme cases, does the signal phase affect the result of the transform?
% The FFT peaks align perfectly with the input frequencies, showing the expected symmetry for real signals. 
% However, the 16 Hz case exhibits significant distortion and leakage because it hits the Nyquist limit, 
% where sampling becomes unstable

