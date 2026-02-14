function [crit, p_range, p_opt] = mvar_criterion(dat,max_p,crit_type, do_plot)

k = size(dat, 1); % number of channels
N = size(dat,2);  % number of samples
p_range = 1:max_p; 
crit = zeros(1,max_p);
for p = p_range
    [~,Vr]=AR_coeff(dat,p);
    switch crit_type
        case 'AIC' 
            crit(p) = log(det(Vr))+2*p*k^2/N;
        case 'HQ'
            crit(p) = log(det(Vr))+2*log(log(N))*p*k^2/N;
        case 'SC'
            crit(p) = log(det(Vr))+log(N)*p*k^2/N;
    end    
end
[CM,p_opt] = min(crit);
if do_plot
    figure()
    plot(p_range, crit);
    hold on 
    plot(p_opt, CM, 'ro')
    xlabel('Model order p')
    ylabel([crit_type, ' criterion'])
    hold off
end
end