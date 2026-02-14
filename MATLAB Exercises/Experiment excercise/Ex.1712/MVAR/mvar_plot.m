function mvar_plot(onDiag,offDiag, f, xlab, ylab, Top_title,scale)
onDiag = abs(onDiag);
offDiag = abs(offDiag);
switch scale
    case 'sqrt'
        onDiag = sqrt(onDiag);
        offDiag = sqrt(offDiag);
    case 'log'
        onDiag = log(onDiag);
        offDiag = log(offDiag);
end

figure()
N_chan = size(onDiag,1);
for i = 1:N_chan
    for j = 1:N_chan
        if i~=j
            onDiag(i,j,:) = 0;
        else
            offDiag(i,i,:)= 0;
        end
    end
end

MaxonDiag   = max(max(max(onDiag)));
MaxoffDiag = max(max(max(offDiag)));


k=0;
for i = 1:N_chan
    for j = 1:N_chan
        k = k+1;
        subplot(N_chan,N_chan,k)
        if i~=j
            bar(f, squeeze( offDiag(i,j,:)))
            ylim([0, MaxoffDiag])
        else
            bar(f, squeeze(real(onDiag(i,j,:))),'FaceColor',[0.7 0.7 0.7], 'EdgeColor',[0.7, 0.7, 0.7] )
            ylim([0, MaxonDiag])
            
        end
        if i == N_chan
            xlabel([xlab, num2str(j)])
        end
        if j == 1
            ylabel([ylab, num2str(i)])
        end
        
    end
end

subplot(N_chan,N_chan,ceil(N_chan/2))
title(Top_title)

