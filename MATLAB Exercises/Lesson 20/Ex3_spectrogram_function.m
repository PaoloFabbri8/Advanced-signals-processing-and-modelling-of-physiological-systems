%%%%%%% Calculation of the spectrogram using Matlab built-in function
%%%%%%% from the Signal Processing Toolbox

% To get some intuition about the influence 
% of the parameters of the spectrogram, we consider complex signals 
%
% 1. Generate a more complex signal 
% chirp signal + Gabor function with frequency "fgab" located at "tgab" 
% (a Gabor function is a mathematical function that combines: 
% a sinusoidal wave with a Gaussian envelope, 
% allowing simultaneous localization in both the time (or spatial) domain 
% and the frequency domain). 
Fs = 1000;
T = 4;
t = 0:1/Fs:T-1/Fs;
s0 = sin(2*pi*t.* (5*t +5) );
fgab=50;%in Hz, this parameter controls the frequency of the Gabor component
tgab=1;%in s, this parameter controls the start time of the Gabor component
gab0 = exp(-0.5*((t-tgab)/0.2).^2).*cos(2*pi*fgab*t);
s =s0 + gab0;

%%%% parameters that can be changed in the construction of the spectrogram
nfft = 250;
w = blackman(nfft);
overlap = ceil(1/2*nfft);

[Sp,f_sp,t_sp] = spectrogram(s,w,overlap,nfft,Fs);

figure(1)
set(gcf,'Color','w');
subplot(2,1,1) % plot the signal and currently analysed fragment
plot(t,s);
xlabel('Time');
ylabel('Amplitude');

subplot(2,1,2);
imagesc(t_sp,f_sp,Sp.*conj(Sp))
% you can try as an alternative display option
% pcolor(t_sp,f_sp,Sp.*conj(Sp))
% shading flat %(no interpolation) or shading interp %(shading with interpolation)
imagesc(t_sp,f_sp,Sp.*conj(Sp))
shading interp
set(gca,'Ydir','Normal');
xlabel('Time');
ylabel('Frequency');
ylim([0,60])