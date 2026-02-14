function  plot_tfr(t,f,tfr,sig)
% Helper function: plot_tfr
figure()
set(gcf,'Color','w')
ax_Sig =      axes('Position',[0.1 0.1 0.7 0.1]);
ax_T_margin = axes('Position',[0.1 0.8 0.7 0.1]);
ax_Map =      axes('Position',[0.1 0.22 0.7 0.58]);
ax_F_margin = axes('Position',[0.8 0.22 0.1 0.58], 'XtickLabels',[], 'YtickLabels',[]);
TimeMarginalDistribution = sum(tfr,1);
F_margin = sum(tfr,2);

imagesc(ax_Map,t,f,tfr)

set(ax_Map,'Ydir','normal')
set(ax_Map,'Xtick',[])
ylabel(ax_Map,'Frequency');


plot(ax_Sig,t,real(sig))
xlim(ax_Sig,[min(t), max(t)])
text(ax_Sig,0.1,0.9,'Signal','Units','normalized','Color','blue');
xlabel(ax_Sig,'Time');


plot(ax_T_margin, t,TimeMarginalDistribution)
xlim(ax_T_margin,[min(t), max(t)])
set(ax_T_margin, 'XtickLabels',[], 'YtickLabels',[]);
text(ax_T_margin,0.1,0.9,'Time marginal distribution','Units','normalized','Color','blue')


plot(ax_F_margin, flipud(F_margin) ,flipud(f))
ylim(ax_F_margin,[min(f), max(f)])
set(ax_F_margin, 'XtickLabels',[], 'YtickLabels',[]);
txt = text(ax_F_margin,0.9,0.9,'Frequency marginal distribution','Units','normalized','Color','blue');
set(txt,'Rotation',-90);
end

