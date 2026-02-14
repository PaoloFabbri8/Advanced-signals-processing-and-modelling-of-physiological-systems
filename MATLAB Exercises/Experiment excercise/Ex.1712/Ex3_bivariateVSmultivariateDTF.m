close all;
clear all;

% This examples shows a comparison of multivariate vs. bivariate approaches to connectivity estimation
%
% Signals are constructed as delayed noise version of the same EEG signal x1.
 
addpath('../MVAR'); % add path to helper functions
load('EEG_alpha.mat');

%Set the lag between the signals in samples:
dt = 1;

%Set the noise factor:
noise_factor = 0.25;

%Extract a fragment of the EEG data.
idx_t0 = 80;
len = 2000;
x1 = data(1, idx_t0      : idx_t0    +len+2*dt);
x1(20) = 30; %This is a marker to visualize the delays between the channels better.

%Create noisy copies of the signal plus noise.
x2 = x1 + noise_factor*std(x1)*randn(size(x1));
x3 = x1 + noise_factor*std(x1)*randn(size(x1));
x4 = x1 + noise_factor*std(x1)*randn(size(x1));
x5 = x1 + noise_factor*std(x1)*randn(size(x1));

%Form a multichannel array - 
% rows represent the channels and introduce progressive delays.
sim1 = [  x1(1+4*dt:end)   
          x2(1+3*dt:end-1*dt) 
          x3(1+2*dt:end-2*dt)  
          x4(1+1*dt:end-3*dt) 
          x5(1     :end-4*dt)  ];
[N_chan, N_samp] = size(sim1);

% The simulation sim1 follows the scheme:
% 
% Zoom of the set of signals
figure()
idx = 1:50;
Min = min(min(sim1(:,idx)));
Max = max(max(sim1(:,idx)));
for i =1:N_chan
    subplot(N_chan,1,i)
    plot(sim1(i, idx));
    xlabel('Time [samples]');
    ylabel(num2str(i))
    ylim([Min, Max]);
    grid on
end

% Model estimation
% We will estimate the model order using the Akaike criterion. 
max_p = 15;
crit_type ='AIC';
f = (0:0.1:64)';
N_f = length(f);

% SPECTRA
% First, let us examine the estimation of spectra and cross spectra 
% using the bivariate and multivariate approach.

% Bivariate approach
% In this case, the order of the model is estimated separately 
% for each pair of channels. Note the optimal order printed below.
S_bivariate = zeros(N_chan,N_chan, N_f); 
for ch1 = 1:N_chan
    for ch2 = ch1+1:N_chan
        x = [sim1(ch1,:)
            sim1(ch2,:)];
        [~, ~, p_opt] = mvar_criterion(x, max_p, crit_type, false);
        disp(['Optimal model order for channel pair: ', num2str(ch1), ' and ', num2str(ch2), ' p = ', num2str(p_opt)])
        [Ar, V]=AR_coeff(x, p_opt);
        [H, ~] = mvar_H(Ar, f, Fs);
        S_2chan = zeros(2,2, N_f);
        for fi = 1:length(f) % compute spectrum for the pair ch1, ch2
            S_2chan(:,:,fi) = squeeze(H(:,:,fi))*V*(squeeze(H(:,:,fi))');
        end
        S_bivariate(ch1,ch1,:) = S_2chan(1,1,:);
        S_bivariate(ch2,ch2,:) = S_2chan(2,2,:);
        S_bivariate(ch1,ch2,:) = S_2chan(1,2,:);
        S_bivariate(ch2,ch1,:) = S_2chan(2,1,:);  
    end
end

%Multivariate approach: in this case a single model order is estimated
S_multi = zeros(N_chan,N_chan, N_f); 
[~, ~, p_opt] = mvar_criterion(sim1, max_p, crit_type, false);
disp(['Optimal model order for multivariate approach: ', num2str(p_opt)])
[Ar, V]=AR_coeff(sim1, p_opt);
[H, ~] = mvar_H(Ar, f, Fs);

for fi = 1:length(f) % compute spectrum for all the channels analytically
    S_multi(:,:,fi) = squeeze(H(:,:,fi))*V*(squeeze(H(:,:,fi))');
end

%Plot of the results:
mvar_plot(S_bivariate, S_bivariate, f, 'Chan.', 'Chan. ', {'Bivariate approach: ', '  Spectrum (on the diagonal) and cross-spectrum (off the diagonal)'},'sqrt');
mvar_plot(S_multi, S_multi, f, 'Chan.', 'Chan. ', {'Multivariate approach', 'Spectrum (on the diagonal)  and cross-spectrum (off the diagonal)'},'sqrt');
%   Usually, the differences in spectra are not very pronounced. 

% Directed transfer function (DTF): note the DTF is not normalized
% Bivariate computations
DTF_bivariate = zeros(N_chan,N_chan, N_f); 
for ch1 = 1:N_chan
    for ch2 = ch1+1:N_chan
        x = [sim1(ch1,:)
            sim1(ch2,:)];
        [~, ~, p_opt] = mvar_criterion(x, max_p, crit_type, false);
        [Ar, ~]=AR_coeff(x, p_opt);
        [H, ~] = mvar_H(Ar, f, Fs);
        DTF_2chan = abs(H).^2;
        
        DTF_bivariate(ch1,ch2,:) = DTF_2chan(1,2,:);
        DTF_bivariate(ch2,ch1,:) = DTF_2chan(2,1,:);
    end
end

%Multivariate computations
[~, ~, p_opt] = mvar_criterion(sim1, max_p, crit_type, false);
[Ar, ~]=AR_coeff(sim1, p_opt);
[H, ~] = mvar_H(Ar, f, Fs);
DTF = abs(H).^2;%non-normalized
%Let's  plot the results in the table form.
mvar_plot(S_bivariate, DTF_bivariate,   f, 'From ', 'To ', {'Bivariate DTF',  ' '},'sqrt');
mvar_plot(S_multi, DTF,   f, 'From ', 'To ', {'Mutlivariate DTF',  ' '},'sqrt');
