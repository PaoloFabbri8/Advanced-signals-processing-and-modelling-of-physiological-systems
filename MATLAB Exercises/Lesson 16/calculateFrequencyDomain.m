function [TP,VLF,LF,HF,LFn,HFn,LFHF]=calculateFrequencyDomain(series,spectype,graph,subj,cond);

% input: 
% series = NN time series (in seconds);
% spectype = type of spectrum estimation: 1, periodogram, 2, welch, 3, AR;
% graph = 0, no display of spectrum; 1, display of spectrum;
% subj = subject number; cond = 1, rest, 2, tilt: only to create figure with patient identifier and condition

% output: 
% TP = total power (in s^2); 
% VLF = power in the very low frequency band  (in s^2); 
% LF = power in the low frequency band  (in s^2);
% HF = power in the high frequency band  (in s^2);
% LFn = normalized LF (in normalized units);
% HFn = normalized HF (in normalized units);
% LF/HF = sympathovagal balance

sz=length(series);
% frequency limits of the different bands
rangeVLF=[0 0.04];
rangeLF=[0.04 0.15];
rangeHF=[0.15 0.4];

meanNN=mean(series);
fs=1/meanNN; % the sampling frequency of the series is assumed 
% to be equal to the inverse of the average RR interval
series=series-meanNN; % the series is made zero-mean before spectral analysis

if spectype==1
    % spectrum calculation with periodogram
    window=hamming(sz); % the window type can be changed
    nfft=sz; % nfft can be changed, if nfft>sz zero-padding is applied
    [P,f]=periodogram(series,window,nfft,fs);
elseif spectype==2
    % spectrum calculation with Welch approach
    N=sz/2;% window dimension -> can be changed
    nfft=256; % nfft can be changed, if nfft>N zero-padding is applied
    overlap=N/2; % overlap is set to half-window
    window=hamming(N);% the window type can be changed
    [P,f]=pwelch(series,window,overlap,nfft,fs);
elseif spectype==3
    % spectrum calculation with AR approach
    N=length(series);
    % AR model identification by Akaike criterion 
    % (NB orders are limited between 4 and 16)
    orders=4:1:16;
    for p=orders
        [a,e]=aryule(series,p);
        % this function calculates the AR model parameters 
        % and the prediction error by Yule-Walker equations
        AIC(p)=2*p+N*log(sqrt(e));
    end
    % identification of the minimum
    [minA,posA]=min(AIC); 
    orderA=orders(posA);
    % calculation of the residues 
    modelA=ar(series,orderA,'yw');
    figure;
    resid(series,modelA);
    % AR spectrum
    nfft=512; %nfft can be set at the desired value, 
              % since the spectrum is calculated from the model
    [P,f] = pyulear(series,orderA,nfft,fs);
    % the spectrum is calculated by Yule-walker equations 
end

% identify the indices corresponding to the specified frequency ranges
nVLF=find((f>=rangeVLF(1,1))&(f<=rangeVLF(1,2)));
nLF=find((f>rangeLF(1,1))&(f<=rangeLF(1,2)));
nHF=find((f>rangeHF(1,1))&(f<=rangeHF(1,2)));

if graph==1
% plot spectrum and distinguish with colour different frequency bands
    figure;
    set(gcf,'Color','w');
    plot(f,P,'-k');
    hold on;
    x1 = f(nVLF);
    y1 = P(nVLF);
    area(x1,y1,'FaceColor', [1 0.6 0.6], 'FaceAlpha', 0.4, 'EdgeColor', 'none');
    hold on;
    x2 = f(nLF);
    y2 = P(nLF);
    area(x2,y2,'FaceColor', [0.6 1 0.6], 'FaceAlpha', 0.4, 'EdgeColor', 'none');
    hold on;
    x3 = f(nHF);
    y3 = P(nHF);
    area(x3,y3,'FaceColor', [0.6 0.6 1], 'FaceAlpha', 0.4, 'EdgeColor', 'none');
    ylabel('PSD (s^2/Hz)');
    xlabel('Frequency (Hz)');
    if ((spectype==1)|(spectype==2))
        if cond==1
            title(strcat('Subj.',num2str(subj),' rest'));
        elseif cond==2
            title(strcat('Subj.',num2str(subj),' tilt'));
        end
    elseif spectype==3
        if cond==1
            title(strcat('Subj.',num2str(subj),' rest;',' model order=',num2str(orderA)));
        elseif cond==2
            title(strcat('Subj.',num2str(subj),' tilt;',' model order=',num2str(orderA)));
        end
    end
end

% calculate spectral power as the area under the whole spectrum (TP) 
% or in different frequency ranges
df=mean(diff(f));% frequency resolution
TP=sum(P)*df;
VLF=sum(P(nVLF))*df;
LF=sum(P(nLF))*df;
HF=sum(P(nHF))*df;
LFn=100*LF/(TP-VLF);
HFn=100*HF/(TP-VLF);
LFHF=LF/HF;