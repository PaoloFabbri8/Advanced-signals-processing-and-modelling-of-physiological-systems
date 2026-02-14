clear all;
close all;

% Computation of Information metrics for univariate cardiac series
npat=2; % choose the patient 

p=2; % number of lagged components to form the past history of the process
Q=6; % n. of quantization levels for binning estimator
            
%% load cardiovascular data
data=load('RRdata_rest_tilt.mat');

rr_rest1=data.RRrest(:,1);
rr_tilt1=data.RRtilt(:,1);
Y=[rr_rest1,rr_tilt1];

[N,M]=size(Y); 

%% Univariate analysis - BINNING estimator
% Analysis of the First (rest) time series
j=1;
% Information Storage, New Information (Univariate)
out1=InfoDyn_Binning(Y,p,j,Q); % ha tre campi: 1 stima info nella serie, 2 stima entropia condizionionata, 3 inform storage
Hy1=out1.Hy;
Ny1=out1.Hy_y;
Sy1=out1.Sy;

% Analysis of the Second (tilt) time series
j=2;
% Information Storage, New Information (Univariate)
out2=InfoDyn_Binning(Y,p,j,Q); % ha tre campi: 1 stima info nella serie, 2 stima entropia condizionionata, 3 inform storage
Hy2=out2.Hy;
Ny2=out2.Hy_y;
Sy2=out2.Sy;

%% plots and disps
label{1}='RR_rest'; label{2}='RR_tilt';
figure(1);
set(gcf,'Color','w');
subplot(2,1,1); plot(Y(:,1),'-ok'); zoom xon; title('Series 1: RR_r_e_s_t');
subplot(2,1,2); plot(Y(:,2),'-ok'); zoom xon; title('Series 2: RR_t_i_l_t');

clc;
j=1;
disp('BINNING ESTIMATOR');
disp(['System Information ' label{j} ': Hy=' num2str(Hy1)]);
disp(['New Information ' label{j} ': Ny=' num2str(Ny1)]);
disp(['Information Storage ' label{j} ': Sy=' num2str(Sy1)]);
disp(' ');

j=2;
disp('BINNING ESTIMATOR');
disp(['System Information ' label{j} ': Hy=' num2str(Hy2)]);
disp(['New Information ' label{j} ': Ny=' num2str(Ny2)]);
disp(['Information Storage ' label{j} ': Sy=' num2str(Sy2)]);
disp(' ');
