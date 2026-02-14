% Loading Files
load('Ex.16-12/Sub1_Equivital.mat')
disp('Exploring Sub1_Equivital')
whos %analyzing workspace variables

% Visualizzare le prime righe di Biomatrix
disp('Visualization of Biomatrix data')
head(Biomatrix)

% Estrarre i dati da Biomatrix
time_bio = Biomatrix(:, 1);  % Prima colonna: tempo
HR = Biomatrix(:, 2);        % Seconda colonna: Heart Rate
BR = Biomatrix(:, 3);        % Terza colonna: Breathing Rate  
T = Biomatrix(:, 4);         % Quarta colonna: Temperatura

length(time_bio)

% ECGmatrix: 3 colonne
time_ecg = ECGmatrix(:, 1); % Prima colonna: tempo ECG
ECG_lead1 = ECGmatrix(:, 2); % Seconda colonna: ECG lead1
ECG_lead2 = ECGmatrix(:, 3); % Terza colonna: ECG lead2

% Breathmatrix: 2 colonne
time_breath = Breathmatrix(:, 1); % Prima colonna: tempo Breath
breath_wave = Breathmatrix(:, 2); % Seconda colonna: wave Breath

% Accmatrix: 4 colonne
time_acc = Accmatrix(:, 1);
acc_lateral = Accmatrix(:, 2);      % Accelerazione laterale
acc_longitudinal = Accmatrix(:, 3);  % Accelerazione longitudinale
acc_vertical = Accmatrix(:, 4);      % Accelerazione verticale

% RRmatrix: 2 colonne
time_rr = RRmatrix(:, 1); % Prima colonna: tempo RR
RR_interval = RRmatrix(:, 2); % Seconda colonna: tempo RR interval

%% Biomatrix - 3 segnali
figure('Name', 'Biomatrix - Subject 1')
ax1 = subplot(3,1,1);
plot(time_bio, HR)
ylabel('Heart Rate (bpm)')
title('Biomatrix - Subject 1')
grid on

ax2 = subplot(3,1,2);
plot(time_bio, BR)
ylabel('Breathing Rate (br/min)')
grid on

ax3 = subplot(3,1,3);
plot(time_bio, T)
ylabel('Temperature (°C)')
xlabel('Time (s)')
grid on

linkaxes([ax1, ax2, ax3], 'x')  % Collega gli assi x

%% ECGmatrix - 2 segnali
figure('Name', 'ECGmatrix - Subject1')
ax4 = subplot(2,1,1);
plot(time_ecg, ECG_lead1)
ylabel('ECG Lead1 (mV)')
title('ECGmatrix - Subject1')
grid on

ax5 = subplot(2,1,2);
plot(time_ecg, ECG_lead2)
ylabel('ECG Lead2 (mV)')
xlabel('Time ECG (s)')
grid on

%% Breathmatrix - 1 segnali
figure('Name', 'Breathmatrix - Subject1')
plot(time_breath, breath_wave)
ylabel('Breath Wave')
xlabel('Time Breath(s)')
title('Breathmatrix - Subject1')
grid on

%% Accmatrix - 3 segnali
figure('Name', 'Accmatrix - Subject1')
ax6 = subplot(3,1,1);
plot(time_acc, acc_lateral)
ylabel('Lateral Acceleration (g)')
title('Accmatrix - Subject1')
grid on

ax7 = subplot(3,1,2);
plot(time_acc, acc_longitudinal)
ylabel('Longitudinal Acceleration (g)')
grid on

ax8 = subplot(3,1,3);
plot(time_acc, acc_vertical)
ylabel('Vertical Acceleration (g)')
xlabel('Time Acceleration (s)')
grid on

%% RRmatrix - 1 segnali
figure('Name', 'RRmatrix - Subject1')
plot(time_rr, RR_interval)
ylabel('RR Interval (s)')
xlabel('Time RR (s)')
title('RRmatrix - Subject1')
grid on