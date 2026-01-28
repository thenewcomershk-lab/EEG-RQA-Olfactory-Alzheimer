%% Phase space reconstruction for each subject, trial, and channel
clear; clc;
load('cleanEEG AD.mat');   % شامل cleanData

numSubjects = numel(cleanData);
numChannels = size(cleanData{1},1);

XR_all   = cell(numSubjects, numChannels);  
eLag_all = cell(numSubjects, numChannels);
eDim_all = cell(numSubjects, numChannels);

for s = 1:numSubjects
    fprintf('👤 Subject %d / %d\n', s, numSubjects);
    Xs = cleanData{s};  % [ch × time × trials]
    numTrials = size(Xs,3);

    for ch = 1:numChannels
        fprintf('   🎧 Channel %d / %d\n', ch, numChannels);
        XR_all{s,ch}   = cell(1, numTrials);
        eLag_all{s,ch} = zeros(1, numTrials);
        eDim_all{s,ch} = zeros(1, numTrials);

        for tr = 1:numTrials
            x = squeeze(Xs(ch,:,tr));  % سیگنال ۱بعدی

            try
                [XR, eLag, eDim] = phaseSpaceReconstruction(x); % متلب خودش τ و m انتخاب می‌کنه
            catch ME
                warning('⚠️ مشکل در subj=%d ch=%d trial=%d : %s', s,ch,tr,ME.message);
                continue;
            end

            XR_all{s,ch}{tr}   = XR;
            eLag_all{s,ch}(tr) = eLag;
            eDim_all{s,ch}(tr) = eDim;
        end
    end

    % ذخیره‌ی میان‌مرحله‌ای هر ۵ فرد
    if mod(s,5)==0
        save('phaseSpace_subjectwise_partial.mat','XR_all','eLag_all','eDim_all','-v7.3');
        fprintf('💾 Partial save done at subject %d\n', s);
    end
end

% ذخیره نهایی
save('phaseSpace_subjectwise.mat','XR_all','eLag_all','eDim_all','-v7.3');
fprintf('✅ Saved subject-wise phase space reconstructions\n');
