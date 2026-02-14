function [mNN,stdNN,RMSSD,SDSD,NN50,pNN50]=calculateTimeDomain(series);

% input = NN time series (in ms)
% output: 
% mNN = mean value (in ms)
% stdNN = standard deviation (in ms) 
% RMSSD = square root of sum of squared NN differences (in ms) 
% SDSD = standard deviation of NN differences (in ms)
% NN50 = number of differences > 50 ms (in counts)
% pNN50 = percentage of differences > 50 ms (in %)

% calculate mean and standard deviation of the series
mNN=mean(series);
stdNN=std(series);

% calculate differences between subsequent intervals
SD=diff(series);
RMSSD=sqrt((1/length(SD))*sum(SD.^2));
SDSD=std(SD);
NN50=length(find(SD>50));% interval differences > 50 ms
pNN50=NN50/length(SD);
