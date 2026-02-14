% Parametric and non-parametric estimation of power spectra
% Comparison of power spectra estimated through AR modeling (parametric method) with spectra obtained with periodogram and Welch method (non-parametric methods).
% We evaluate the spectra for 8 seconds long fragment of quasi-stationary EEG signal containing alpha rhythm. 
% The signal was sampled with frequency 128Hz.
%  Let's load the signal and look at it:

close all;
clear all;

method=1;%1, yule walker; %2, burg

load('eeg1.mat');

figure()
set(gcf,'Color','w');
t = 0:1/fs:length(s)/fs-1/fs;
plot(t,s,'k');
xlabel('Time [s]')
ylabel('EEG (au)','Rotation',90)
set(gca,'YTickLabel','')
set(gca,'box','off')

%Let's select the model order using AIC and BIC
figure();
set(gcf,'Color','w');
orders = 1:1:50;
AIC=zeros(length(orders),1);
BIC=zeros(length(orders),1);

N = length(s);
for p= orders
    if method==1
        [a,e]=aryule(s,p);%this function calculates the AR model parameters and the prediction error by Yule-Walker equations
    elseif method==2
        [a,e]=arburg(s,p);
    % elseif method==3
    %     [a,e]=arcov(s,p);
    end
    AIC(p)=2*p+N*log(sqrt(e));
    BIC(p)=p*log(N)+N*log(sqrt(e));
end

%Plot the AIC and BIC for the presumed orders, and select optimal order as the minimum of AIC/BIC and mark it with a circle on the plot:
[minA, orderA]=min(AIC); 
[minB, orderB]=min(BIC);

figure();
set(gcf,'Color','w');
plot(orders,AIC,'ro');
hold on;
stem(orderA,AIC(orderA),'*r');
hold on;
plot(orders,BIC,'bo');
hold on;
stem(orderB,BIC(orderB),'*b');
xlim([1,orders(end)]);
ylim([2000 4000]);
grid on;
xlabel('Model order');
ylabel('Criteria','Rotation',90);
legend({'AIC','optimal AIC','BIC','optimal BIC'});

% Once the model order has been estimated, it is important to check that
% the model is able to fit well the data, checking the whiteness of the
% residues
if method==1
    modelA=ar(s,orderA,'yw');
    modelB=ar(s,orderB,'yw');
elseif method==2
    modelA=ar(s,orderA,'burg');
    modelB=ar(s,orderB,'burg');
% elseif method==3
%     modelA=ar(s,orderA,'covariance');
%     modelB=ar(s,orderB,'covariance');
end

figure;
resid(s',modelA);

figure;
resid(s',modelB);

% u=resid(s',modelA);
% xcorr(u,'biased');

% Now, we will estimate the spectra.
% First, compute spectrum for AR model. 
N=length(s);
if method==1
    [P_arA,f_arA] = pyulear(s,orderA,N,fs);%this function includes the calculation of AR coefficient by Yule-walker equations 
    [P_arB,f_arB] = pyulear(s,orderB,N,fs);%this function includes the calculation of AR coefficient by Yule-walker equations 
elseif method==2
    [P_arA,f_arA] = pburg(s,orderA,N,fs);%this function includes the calculation of AR coefficient by Burg algorithm 
    [P_arB,f_arB] = pburg(s,orderB,N,fs);%this function includes the calculation of AR coefficient by Burg algorithm  
% elseif method==3
%     [P_arA,f_arA] = pcov(s,orderA,N,fs);%this function includes the calculation of AR coefficient by covariance approach 
%     [P_arB,f_arB] = pcov(s,orderB,N,fs);%this function includes the calculation of AR coefficient by covariance approach
end
%Second, compute spectra with modified periodogram method. We use the Hamming window.
nfft = N;
windowP = hamming(N); 
[P,f] = periodogram(s,windowP,nfft,fs); 

%Third, compute spectra with the Welch method. We use windows of length 1/10 of the one applied for modified periodogram with half-window overlap
window = hamming(N/10); 
noverlap = floor(length(window)/2);
nfft = length(window);
[Pw,fw] = pwelch(s,window,noverlap,nfft,fs); 

%Plot and compare the spectra obtained with the three methods:
figure()
hold on
plot(f_arA,(P_arA),'LineWidth',2);
hold on;
plot(f_arB,(P_arB),'LineWidth',2);
hold on;
plot(f,(P),'LineWidth',1);
hold on;
plot(fw,(Pw),'LineWidth',1)
xlim([1,35])
legend('AR (AIC)','AR (BIC)','periodogram','Welch')
ylabel('a)','Rotation',0)
xlabel('Frequency [Hz]')

%Try, what happens with the estimate of the AR spectrum when you select the subsequent local minima on the AIC curve as the model order.
