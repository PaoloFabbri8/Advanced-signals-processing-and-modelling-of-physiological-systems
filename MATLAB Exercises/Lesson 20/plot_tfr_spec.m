function  plot_tfr_spec(t_tfr,f_tfr,tfr,t,sig)
% Helper function to plot the spectrogram together with the original signal
% and the marginal distributions.
%   t_tfr,f_tfr,tfr - time, and frequency axis of the spectrogram, the
%   spectrogram itself is in tfr
%
%   t,sig - time axis and the original signal

figure()
set(gcf,'Color','w');
ax_Sig =      axes('Position',[0.1 0.1 0.7 0.1]);
ax_T_margin = axes('Position',[0.1 0.8 0.7 0.1]);
ax_Map =      axes('Position',[0.1 0.22 0.7 0.58]);
ax_F_margin = axes('Position',[0.8 0.22 0.1 0.58], 'XtickLabels',[], 'YtickLabels',[]);


imagesc(ax_Map,t_tfr,f_tfr,tfr)
set(ax_Map,'Ydir','normal')
set(ax_Map,'Xtick',[])
ylabel(ax_Map,'Frequency');


plot(ax_Sig,t,real(sig))
xlim(ax_Sig,[min(t_tfr), max(t_tfr)])
text(ax_Sig,0.1,0.9,'Signal','Units','normalized','Color','blue');
xlabel(ax_Sig,'Time');

TimeMarginalDistribution = sum(tfr,1);
plot(ax_T_margin, t_tfr,TimeMarginalDistribution)
xlim(ax_T_margin,[min(t), max(t)])
set(ax_T_margin, 'XtickLabels',[], 'YtickLabels',[]);
text(ax_T_margin,0.1,0.9,'Time marginal distribution','Units','normalized','Color','blue')

F_margin = sum(tfr,2);
plot(ax_F_margin, flipud(F_margin) ,flipud(f_tfr))
ylim(ax_F_margin,[min(f_tfr), max(f_tfr)])
set(ax_F_margin, 'XtickLabels',[], 'YtickLabels',[]);
txt = text(ax_F_margin,0.9,0.9,'Frequency marginal distribution','Units','normalized','Color','blue');
set(txt,'Rotation',-90);
end

