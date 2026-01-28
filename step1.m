%% مرحله 1 - تمیزسازی داده‌ها (گروه Normal)

numSubjects   = numel(normal);
numChannels   = size(normal(1).epoch,1);
numTimepoints = size(normal(1).epoch,2);

cleanData   = cell(1, numSubjects);
cleanLabels = cell(1, numSubjects);
keptTrials  = cell(1, numSubjects);
numTrialsPerSubject = zeros(1, numSubjects);

for s = 1:numSubjects
    % کپی محلی برای کار امن
    E = normal(s).epoch;     % [chan x time x trials]
    O = normal(s).odor(:);   % برچسب‌ها همیشه ستونی

    % تعداد ترایال‌ها برای همین سوژه
    numTrials_s = size(E,3);
    nLabels     = numel(O);
    numTrialsPerSubject(s) = numTrials_s;

    % اگر برچسب و ترایال برابر نیستند: هم‌ترازی با حداقل طول و هشدار
    if nLabels ~= numTrials_s
        L = min(numTrials_s, nLabels);
        warning('سوژه %d: برچسب‌ها (%d) با ترایال‌ها (%d) برابر نیست → هم‌تراز تا %d.', ...
                 s, nLabels, numTrials_s, L);
        E = E(:,:,1:L);
        O = O(1:L);
        numTrials_s = L;
    end

    % اندیس‌های نویزی (در صورت وجود) و اعتبارسنجی
    noisy = [];
    if isfield(normal(s),'noisy') && ~isempty(normal(s).noisy)
        noisy = normal(s).noisy(:)'; 
    end
    noisy = noisy(noisy >= 1 & noisy <= numTrials_s);

    % ترایال‌های سالم
    keep = setdiff(1:numTrials_s, noisy);

    % اگر چیزی برای نگه‌داشتن نبود
    if isempty(keep)
        warning('سوژه %d: هیچ ترایال سالمی وجود ندارد.', s);
        keptTrials{s}  = [];
        cleanData{s}   = E(:,:,[]);  % [chan x time x 0]
        cleanLabels{s} = O([]);      % 0x1
        continue
    end

    % ذخیره داده‌های تمیز
    keptTrials{s}  = keep;
    cleanData{s}   = E(:,:,keep);
    cleanLabels{s} = O(keep);
end

% گزارش
cleanCounts = cellfun(@(x) size(x,3), cleanData);
fprintf('تعداد ترایال‌های سالم هر فرد:\n');
disp(cleanCounts);

% ذخیره با متادیتا
save('cleanEEG_normal.mat', 'cleanData','cleanLabels','keptTrials', ...
                     'numChannels','numTimepoints','numTrialsPerSubject','-v7.3');
fprintf('✅ داده‌های تمیز ذخیره شدند: cleanEEG_normal.mat\n');
