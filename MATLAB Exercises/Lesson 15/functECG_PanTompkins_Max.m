function [t_PT, signal_PT, posMaxPT, tMaxPT, maxPT] = functECG_PanTompkins_Max(t, signal_raw, filterOrder,Fc_HP_PT, Fc_LP_PT, MinPeakHeight, MinPeakDistanceTh, Fs)

% bandpass filter
design_filter_BP_PT = designfilt('bandpassiir','FilterOrder',filterOrder, ...
    'HalfPowerFrequency1',Fc_HP_PT,'HalfPowerFrequency2',Fc_LP_PT,'DesignMethod','butter','SampleRate',Fs);

signal = filtfilt(design_filter_BP_PT,signal_raw);
    
% five-point derivative
for i=3:numel(signal)-2
    fivepderiv(i) = (-signal(i+2)+8*signal(i+1)-8*signal(i-1)+signal(i-2))/(12/Fs); 
end

% squared derivative signal (similar to rectification)
PT_square_signal = fivepderiv.^2;

% smoothing with moving average
signal_PT = smooth(PT_square_signal,Fs/7);

% time shift since derivative is computed on five-points
t_PT = t(3:end);
 
% minimal RR interval (physiological range) 
MinPeakDistance = MinPeakDistanceTh*Fs;

% identification of the maxima of the filtered signal -> events
[maxPT,posMaxPT] = findpeaks(signal_PT, 'MinPeakHeight',MinPeakHeight,'MinPeakDistance',MinPeakDistance);
tMaxPT = t_PT(posMaxPT);
