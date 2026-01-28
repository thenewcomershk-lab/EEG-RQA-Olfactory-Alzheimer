numSubjects = numel(cleanData); 
numChannels = size(cleanData{1},1);

m   = 3;      % بعد embedding
tau = 5;      % تاخیر (از قبل استخراج شده)
eps = 0.1;    % آستانه

R_all = cell(numSubjects, numChannels);  % ذخیره RP ها

for s = 1:numSubjects
    numTrials = size(cleanData{s},3); 
    for ch = 1:numChannels
        R_trials = cell(1, numTrials); 
        for tr = 1:numTrials
            % سیگنال تک‌بعدی
            x = squeeze(cleanData{s}(ch,:,tr));
            
            % نرمال‌سازی (خیلی توصیه میشه)
            x = (x - mean(x)) / std(x);
            
            % ساخت Recurrence Plot با فاصله اقلیدسی
            R = crp(XR, eDim_all, eLag_all, eps, 'euclidean');
            
            R_trials{tr} = R;
        end
        R_all{s,ch} = R_trials; 
    end
end

save('CRP_AD.mat','R_all','-v7.3');
fprintf('✅ ماتریس‌های Recurrence برای کل گروه ذخیره شد.\n');
