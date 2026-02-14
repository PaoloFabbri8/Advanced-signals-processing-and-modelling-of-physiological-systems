% Exercise 4
% 1. Compute the DFT of a simple signal: x = [1, 2, 3, 4]; Compare the results with doing the calculation by hands.
x = [1, 2, 3, 4];
coef = fft(x);


% 2. Plot the magnitude and phase of X.
fs = 1; 
N = length(coef);
k = 0:N-1;              
fk = (k*fs)/N;

figure

subplot(2,1,1)   
stem(fk, abs(coef))
xlabel('Frequency [Hz]')
ylabel('|X(f)|')
title('Magnitude spectrum vs frequency')

subplot(2,1,2)         
stem(fk, angle(coef))  
title('Phase of X')
xlabel('Frequency [Hz]')
ylabel('Phase [rad]')

% 3. Verify Parseval's theorem numerically.

% Energy in the time domain
energy_time = sum(abs(x).^2);
% Energy in the frequency domain
energy_freq = sum(abs(coef).^2)/N;

disp(['Energy in time domain: ' num2str(energy_time)])
disp(['Energy in frequency domain: ' num2str(energy_freq)])