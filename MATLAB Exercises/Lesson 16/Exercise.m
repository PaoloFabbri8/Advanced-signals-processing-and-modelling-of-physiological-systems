% Exercise Heart Rate Variability Measures
% 1. Load data file "RRdata_rest_tilt.mat". The file contains RR time series of 300 beats from 12 healthy subjects,
% recorded in two conditions; the series are organized in two matrices:
% - RRrest: 300x12 matrix containing RR series from the subjects in supine position;
% - RRtilt: 300x12 matrix subjects from the same subjects in upright position.

load("RRdata_rest_tilt.mat");

column_r = RRrest(:, 1);
column_t = RRtilt(:, 1);

% 2. For each subject, display the RRrest and RRtilt series in the same graph. Are there apparent differences in the mean value
% and patterns of the two series?

%for i = 1:size(RRrest, 2)
%    figure
%    plot(RRrest(:,i), 'b'); hold on;
%    plot(RRtilt(:,i), 'r');
%    xlabel('Sample'); ylabel('Beats');
%    title('RRrest Vs RRtilt series');
%    grid on;
%end

%3. Now that you have had a qualitative idea of the differences, use HRV indices to quantify these behaviours.
% To calculate time and frequency-domain indices, you can use the functions:
% [mNN, stdNN, RMSSD, SDSD, NN50, pNN50] = calculateTimeDomain (RRseries);
% [TP, VLF, LF, HF, LFn, HFn, LFHF] = calculateFrequencyDomain (RRseries,spectype,graph,subj,cond);
% Input and output are described in the functions. Pay attention on how the different indices are computed. 
% For the frequency domain indices have a look to the spectra in the two conditions.
% 4. For each index, build a 12x2 matrix, containing the index value of all patients in both conditions (you can also construct a
% global matrix containing all the parameters, 12x2xN, where N is the number of parameters).

matrix_time = zeros(size(RRrest,2), 2, 6);

disp("Time Domain metrics")
for i = 1:size(RRrest, 2)

    [mNN_r, stdNN_r, RMSSD_r, SDSD_r, NN50_r, pNN50_r] = calculateTimeDomain(RRrest(:, i));
    [mNN_t, stdNN_t, RMSSD_t, SDSD_t, NN50_t, pNN50_t] = calculateTimeDomain(RRtilt(:, i));
    matrix_time(i, 1, :) = [mNN_r, stdNN_r, RMSSD_r, SDSD_r, NN50_r, pNN50_r];
    matrix_time(i, 2, :) = [mNN_t, stdNN_t, RMSSD_t, SDSD_t, NN50_t, pNN50_t];

end

matrix_freq = zeros(size(RRrest,2), 2, 7);

for k = 1:size(RRrest, 2)

    [TP_r, VLF_r, LF_r, HF_r, LFn_r, HFn_r, LFHF_r] = calculateFrequencyDomain(RRrest(:, k)/1000,1,1,k,1);
    [TP_t, VLF_t, LF_t, HF_t, LFn_t, HFn_t, LFHF_t] = calculateFrequencyDomain(RRtilt(:, k)/1000,1,1,k,1);
    matrix_freq(k, 1, :) = [TP_r, VLF_r, LF_r, HF_r, LFn_r, HFn_r, LFHF_r];
    matrix_freq(k, 2, :) = [TP_t, VLF_t, LF_t, HF_t, LFn_t, HFn_t, LFHF_t];

end

% 5. Compare the indices in the two conditions, building a boxplot (boxplot function) for each index.

time_labels = {'mNN','stdNN','RMSSD','SDSD','NN50','pNN50'};

for i = 1:6
    figure
    data = squeeze(matrix_time(:,:,i));   
    boxplot(data, {'Rest','Tilt'});
    ylabel(time_labels{i});
    title(['Time-domain HRV: ', time_labels{i}]);
    grid on
end

freq_labels = {'TP','VLF','LF','HF','LFn','HFn','LF/HF'};

for i = 1:7
    figure
    data = squeeze(matrix_freq(:,:,i));   
    boxplot(data, {'Rest','Tilt'});
    ylabel(freq_labels{i});
    title(['Frequency-domain HRV: ', freq_labels{i}]);
    grid on
end

% 6. Assess the statistical difference of the index values in the two conditions using paired t-test (ttest function) 
% or signed rank test (signrank function). To choose the test you can evaluate the normality of the paired differences 
% using lillietest function).

alpha = 0.05;

disp('--- TIME DOMAIN STATISTICAL TESTS ---')

for i = 1:6
    data = squeeze(matrix_time(:,:,i));   % 12x2
    diff = data(:,2) - data(:,1);         % Tilt - Rest

    % Normality test on paired differences
    h_norm = lillietest(diff);

    if h_norm == 0
        % Normal distribution → paired t-test
        [h,p] = ttest(data(:,2), data(:,1));
        test_name = 'paired t-test';
    else
        % Non-normal → Wilcoxon signed-rank
        p = signrank(data(:,2), data(:,1));
        h = p < alpha;
        test_name = 'signed-rank test';
    end

    fprintf('%s: %s | p = %.4f | significant = %d\n', ...
        time_labels{i}, test_name, p, h);
end


disp('--- FREQUENCY DOMAIN STATISTICAL TESTS ---')

for i = 1:7
    data = squeeze(matrix_freq(:,:,i));   % 12x2
    diff = data(:,2) - data(:,1);

    h_norm = lillietest(diff);

    if h_norm == 0
        [h,p] = ttest(data(:,2), data(:,1));
        test_name = 'paired t-test';
    else
        p = signrank(data(:,2), data(:,1));
        h = p < alpha;
        test_name = 'signed-rank test';
    end

    fprintf('%s: %s | p = %.4f | significant = %d\n', ...
        freq_labels{i}, test_name, p, h);
end
