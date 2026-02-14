function [posRPeakECG, tPosRPeakECG, massimoRPeakECG] = functECG_findRPeak(t, signal, PosMaxECG_PT)

    for i=1:numel(PosMaxECG_PT)
        centralPoint = PosMaxECG_PT(i);
        winwidth = 40;
        startPoint = centralPoint-winwidth;
        if (startPoint < 1)
            startPoint =1;
        end
        endPoint = centralPoint+winwidth;
        if (endPoint > numel(signal))
            endPoint = numel(signal);
        end

        arrayTemp = signal(startPoint:endPoint);
        [massimoRtmp,posMassimoRtmp] = max(arrayTemp);

        massimoRPeakECG(i,1) = massimoRtmp;
        posRPeakECG(i,1) = posMassimoRtmp+startPoint-1;
        tPosRPeakECG(i,1) = t(posRPeakECG(i));
    end

end