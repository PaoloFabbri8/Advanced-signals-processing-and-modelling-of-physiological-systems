close all;
clear all;

% Estimation of the order of the AR process with Akaike and Bayesian
% Information Criteria

% Let's consider AR process with the following coefficients:
a=[0.2,-0.5,-0.3,0.1,0.2];% AR model coefficients
epsilon=10;% Input noise
N = 600;% Length of the time series
Nrep = 20;% Number of stochastic processes generated

method=3;% AR model estimation by: 1, Yule-Walker; 2, Burg; 3, Covariance method
graph=1;%1, plot the realizations and IC curves, 0, no graphs (set to 0 by default, if Nrep is >10)
if Nrep>10
    graph=0;
end
%First, let's generate 5 realizations of this process and see their time corse: 
x=zeros(N,Nrep);
p = length(a); % model order

if graph==1
    figure;
    set(gcf,'Color','w');
end
for r =1:Nrep
    x1=zeros(1,N);
    for i= p +1 :N
        x1(i)= a*x1(i-1:-1:i-p)'+epsilon*randn();
    end
    x(:,r)=x1;
    if graph==1
        subplot(Nrep,1,r)
        plot(x1(1:end))
        ylim([-100 100])
        ylabel([num2str(r), ')'],'Rotation', 0)
        if r==Nrep
            xlabel('Samples')
            title('Realizations of the AR proces');
        end
    end
end

%Note that each realization is different, but they have common characteristic of waxing and waning structures of oscillations with similar frequency. 

% Criteria for model order selection
% From the construction of the simulation, we know that the actual order of the process is 5. However, how can we estimate it if we were given only the time series of one realization? 
% We can use the Akaike information criterion (AIC) or minimum description length (MDL). Both criteria contain a term of reward for decreasing the residual variance and a term for penalty for the number of estimated parameters.
% We compute the ACI and MDL for a series of persumed orders, and we seek their minima:
persumed_orders = 1:15;
minima=zeros(Nrep,2);% estimated minima for each realization, for the two methods

for r=1:Nrep
    x1=x(:,r);
    AIC = zeros(1,length(persumed_orders));
    BIC = zeros(1,length(persumed_orders));

    for p=persumed_orders
        if method==1
            [a,e]=aryule(x1,p);
        elseif method==2
            [a,e]=arburg(x1,p);
        elseif method==3
            [a,e]=arcov(x1,p);
        end
        AIC(p)=2*p+N*log(sqrt(e));
        BIC(p)=p*log(N)+N*log(sqrt(e));
    end
    % The minimum can be observed on a plot:
    if graph==1
        figure()
        set(gcf,'Color','w');
        plot(persumed_orders,AIC,'r o-')
        hold on
        plot(persumed_orders,BIC,'b o-')
        grid on
        legend('AIC','BIC')
        xlabel('Model order p')
        ylabel('IC(p)')
        grid on
    end

    [minval1,minima(r,1)]=min(AIC);
    [minval2,minima(r,2)]=min(BIC);

end
minima
median(minima,1)
iqr(minima,1)
% Repeat the computations for a few times, each time the realization will be different.
%  Note the consistency of the minima.


figure('Color','w'); hold on;

% valori di AIC
x1 = 1 + 0.1*randn(size(minima,1),1); % jitter
scatter(x1, minima(:,1), 'filled');
yline(5,'r--','True order'); % linea orizzontale p=5
xlim([0.5 1.5])
xticks(1)
xticklabels({'AIC'})
ylabel('Estimated order')
title('Distribution of AR orders (AIC)')

% valori di BIC
figure('Color','w'); hold on;
x2 = 1 + 0.1*randn(size(minima,1),1);
scatter(x2, minima(:,2), 'filled');
yline(5,'r--','True order'); % linea orizzontale p=5
xlim([0.5 1.5])
xticks(1)
xticklabels({'BIC'})
ylabel('Estimated order')
title('Distribution of AR orders (BIC)')