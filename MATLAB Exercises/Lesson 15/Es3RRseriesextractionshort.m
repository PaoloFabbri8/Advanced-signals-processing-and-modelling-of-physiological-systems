clear all;
close all;

load('ECGdataok.mat');

ECG=ECG1;
time=0:1/fs:(length(ECG)-1)/fs;

ButtFilt=1;% filter of the signal (if necessary)
filterOrder_ECG=4; % filter order
Fc_HP_ECG=0.5; % frequency of the high-pass 
Fc_LP_ECG=20; % frequency of the low-pass

%% Butterworth filtering
if ButtFilt==1
    design_filter_BP = designfilt('bandpassiir','FilterOrder',filterOrder_ECG, ...
    'HalfPowerFrequency1',Fc_HP_ECG,'HalfPowerFrequency2',Fc_LP_ECG,'DesignMethod','butter','SampleRate',fs);
    ECG_BP = filtfilt(design_filter_BP,ECG);
else
    ECG_BP = ECG;
end

figure;
set(gcf,'Color','w');
h1=subplot(2,1,1);
plot(time,ECG,'-k');
xlabel('time (s)');
ylabel('Raw ECG')
h2=subplot(2,1,2);
plot(time,ECG_BP,'-k');
xlabel('time (s)');
ylabel('Filtered ECG');
linkaxes([h1,h2],'x');% this command link the zoom level of different axes

%%R-peak detection by Pan-Tompkins algorithm
Fc_HP_PT=5; %frequenza di taglio inferiore per il filtro passabanda dell'algoritmo di Pan-Tompkins
Fc_LP_PT=15; %frequenza di taglio superiore per il filtro passabanda dell'algoritmo di Pan-Tompkins
    
MinPeakHeight_ECG = prctile(ECG,75);
MinPeakDistanceTh_ECG=0.3; % minimal distance between two peaks (in seconds) 
    
% Event identification by Pan-Tompkins algorithm
[t_ECG_PT, ECG_PT, posMax_ECG_PT, tMax_ECG_PT, max_ECG_PT] = functECG_PanTompkins_Max(time, ECG, filterOrder_ECG, Fc_HP_PT, Fc_LP_PT, MinPeakHeight_ECG, MinPeakDistanceTh_ECG, fs);
    
% Fiducial point for event assignment -> R-peak of the signal
[posRPeakECG,tPosRPeakECG,maxRPeakECG] = functECG_findRPeak(time, ECG_BP, posMax_ECG_PT);

% Calculation of the RR time series
RR=diff(tPosRPeakECG);
RRseries=[tPosRPeakECG(2:end),RR]; %assign the time of the second peak as time of the RR series

