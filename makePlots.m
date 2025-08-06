clear;
close all;

trial = 2;
numTrials = 3;
plotSlices = 0;
plotMultiSlices = 1;
plotErrorSlices = 1;

warning('off', 'MATLAB:table:ModifiedAndSavedVarnames')
A488_1 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (optimize z)_20241121_145127.xlsx", "Sheet", "A488_1");
A488_2 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (optimize z)_20241121_145127.xlsx", "Sheet", "A488_2");
A488_3 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (optimize z)_20241121_145127.xlsx", "Sheet", "A488_3");
Cy3_1 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (optimize z)_20241121_145127.xlsx", "Sheet", "Cy3_1");
Cy3_2 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (optimize z)_20241121_145127.xlsx", "Sheet", "Cy3_2");
Cy3_3 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (optimize z)_20241121_145127.xlsx", "Sheet", "Cy3_3");
Cy5_1 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (optimize z)_20241121_145127.xlsx", "Sheet", "Cy5_1");
Cy5_2 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (optimize z)_20241121_145127.xlsx", "Sheet", "Cy5_2");
Cy5_3 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (optimize z)_20241121_145127.xlsx", "Sheet", "Cy5_3");
Names = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (optimize z)_20241121_145127.xlsx", "Sheet", "Names");

CA488_1 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (lid fixed Z)_20241203_172706.xlsx", "Sheet", "A488_1");
CA488_2 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (lid fixed Z)_20241203_172706.xlsx", "Sheet", "A488_2");
CA488_3 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (lid fixed Z)_20241203_172706.xlsx", "Sheet", "A488_3");
CCy3_1 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (lid fixed Z)_20241203_172706.xlsx", "Sheet", "Cy3_1");
CCy3_2 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (lid fixed Z)_20241203_172706.xlsx", "Sheet", "Cy3_2");
CCy3_3 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (lid fixed Z)_20241203_172706.xlsx", "Sheet", "Cy3_3");
CCy5_1 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (lid fixed Z)_20241203_172706.xlsx", "Sheet", "Cy5_1");
CCy5_2 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (lid fixed Z)_20241203_172706.xlsx", "Sheet", "Cy5_2");
CCy5_3 = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (lid fixed Z)_20241203_172706.xlsx", "Sheet", "Cy5_3");
CNames = readtable("Neuhoff_A488Cy3Cy5_Optimalmultireads (lid fixed Z)_20241203_172706.xlsx", "Sheet", "Names");

k = 1;
for i = 2:3
    for j = 2:13
        samples(k).Name = Names{i,j}{1};
        samples(k).A488 = [str2double(A488_1{i,j}{1}), str2double(A488_2{i,j}{1}), str2double(A488_3{i,j}{1})];
        samples(k).Cy3 = [str2double(Cy3_1{i,j}{1}), str2double(Cy3_2{i,j}{1}), str2double(Cy3_3{i,j}{1})];
        samples(k).Cy5 = [str2double(Cy5_1{i,j}{1}), str2double(Cy5_2{i,j}{1}), str2double(Cy5_3{i,j}{1})];
        samples(k).LeftBrush = str2double(Names{i,j}{1}(2:3));
        samples(k).RightBrush = str2double(Names{i,j}{1}(5:6));
        samples(k).LeftLatch = str2double(Names{i,j}{1}(8:9));
        samples(k).RightLatch = str2double(Names{i,j}{1}(11:12));
        k=k+1;
    end
end
for j = 2:5
    i=4;
    samples(k).Name = Names{i,j}{1};
    samples(k).A488 = [str2double(A488_1{i,j}{1}), str2double(A488_2{i,j}{1}), str2double(A488_3{i,j}{1})];
    samples(k).Cy3 = [str2double(Cy3_1{i,j}{1}), str2double(Cy3_2{i,j}{1}), str2double(Cy3_3{i,j}{1})];
    samples(k).Cy5 = [str2double(Cy5_1{i,j}{1}), str2double(Cy5_2{i,j}{1}), str2double(Cy5_3{i,j}{1})];
    samples(k).LeftBrush = str2double(Names{i,j}{1}(2:3));
    samples(k).RightBrush = str2double(Names{i,j}{1}(5:6));
    samples(k).LeftLatch = str2double(Names{i,j}{1}(8:9));
    samples(k).RightLatch = str2double(Names{i,j}{1}(11:12));
    k=k+1;
end
blanks.A488 = [str2double(A488_1{4,6}{1}), str2double(A488_2{4,6}{1}), str2double(A488_3{4,6}{1})];
blanks.Cy3 = [str2double(Cy3_1{4,6}{1}), str2double(Cy3_2{4,6}{1}), str2double(Cy3_3{4,6}{1})];
blanks.Cy5 = [str2double(Cy5_1{4,6}{1}), str2double(Cy5_2{4,6}{1}), str2double(Cy5_3{4,6}{1})];

% Loading Additional Control Data
i=2;
for j = [3 4 5 6 7 8 9]
    samples(k).Name = CNames{i,j}{1};
    samples(k).A488 = [str2double(CA488_1{i,j}{1}), str2double(CA488_2{i,j}{1}), str2double(CA488_3{i,j}{1})];
    samples(k).Cy3 = [str2double(CCy3_1{i,j}{1}), str2double(CCy3_2{i,j}{1}), str2double(CCy3_3{i,j}{1})];
    samples(k).Cy5 = [str2double(CCy5_1{i,j}{1}), str2double(CCy5_2{i,j}{1}), str2double(CCy5_3{i,j}{1})];
    samples(k).LeftBrush = str2double(CNames{i,j}{1}(2:3));
    samples(k).RightBrush = str2double(CNames{i,j}{1}(5:6));
    samples(k).LeftLatch = str2double(CNames{i,j}{1}(8:9));
    samples(k).RightLatch = str2double(CNames{i,j}{1}(11:12));
    k=k+1;
end
blanks.CA488 = [str2double(CA488_1{2,12}{1}), str2double(CA488_2{2,12}{1}), str2double(CA488_3{2,12}{1})];
blanks.CCy3 = [str2double(CCy3_1{2,12}{1}), str2double(CCy3_2{2,12}{1}), str2double(CCy3_3{2,12}{1})];
blanks.CCy5 = [str2double(CCy5_1{2,12}{1}), str2double(CCy5_2{2,12}{1}), str2double(CCy5_3{2,12}{1})];

% Additional control samples
s6_6 = (samples(30).Cy3(trial)-blanks.CCy3(trial))/(samples(30).A488(trial) - blanks.CA488(trial)); % 06_06
s7_7 = (samples(32).Cy5(trial)-blanks.CCy5(trial))/(samples(32).A488(trial) - blanks.CA488(trial)); % 07_07
s7_6 = (samples(31).Cy5(trial)-blanks.CCy5(trial))/(samples(31).A488(trial) - blanks.CA488(trial)); % 07_06


if plotMultiSlices
% Right Quench Right Brush
rightQRB = figure('Position',[10 100 800 600]);
fullQuenchVal = (mean(samples(3).Cy3) - mean(blanks.Cy3)) / (mean(samples(3).A488) - mean(blanks.A488));
noQuenchVal = (mean(samples(2).Cy3) - mean(blanks.Cy3)) / (mean(samples(2).A488) - mean(blanks.A488));
midVal = (mean(samples(1).Cy3) - mean(blanks.Cy3)) / (mean(samples(1).A488) - mean(blanks.A488));
for i  = [0 5 10 20 30]
    % c = colororder;
    latchInds67 = ([samples.LeftLatch]==6)&([samples.RightLatch]==7);
    brushSamples = samples(([samples.LeftBrush]==i)&latchInds67);
    brushSamplesCy3 = reshape([samples(([samples.LeftBrush]==i)&latchInds67).Cy3], [numTrials,size(brushSamples,2)]);
    brushSamplesA488 = reshape([samples(([samples.LeftBrush]==i)&latchInds67).A488], [numTrials,size(brushSamples,2)]);
    brushSamplesCy3 = brushSamplesCy3 - mean(blanks.Cy3);
    brushSamplesA488 = brushSamplesA488 - mean(blanks.A488);
    % plotSamples = (brushSamplesCy3(trial:numTrials:end)-blanks.Cy3(trial))./(brushSamplesA488(trial:numTrials:end) - blanks.A488(trial));
    normCy3 = (brushSamplesCy3./brushSamplesA488);
    normnormCy3 = normCy3./noQuenchVal;
    errorbar([brushSamples.RightBrush], mean(1-normnormCy3), std(1-normnormCy3)/sqrt(3), ...
        '-o', 'DisplayName', strcat("Left Brushes ", num2str(i), ' nt') , 'LineWidth',2, 'MarkerSize',9, 'CapSize', 10);
    hold on
end
% noQuench = yline(noQuenchVal, '-g','LineWidth',3, 'DisplayName','No Quenching');
mid = yline(1-midVal/noQuenchVal, '-r','LineWidth',3, 'DisplayName','Unbiased Quenching');
xlabel('Right Brush Length')
xlim([-1 31])
ylim([-0.02 0.5])
xticks(0:5:30)
ylabel('Right Quenching')
grid on
legend('Location','best')
set(gca, 'FontWeight', "bold", "FontSize", 16)
saveas(rightQRB, sprintf(strcat('plots/','Right Quench vs. Right Brush Trial %d.png'), trial))

% Right Quench Left Brush
rightQLB = figure('Position',[10 100 800 600]);
for i  = [0 5 10 20 30]
    % c = colororder;
    latchInds67 = ([samples.LeftLatch]==6)&([samples.RightLatch]==7);
    brushSamples = samples(([samples.RightBrush]==i)&latchInds67);
    brushSamplesCy3 = reshape([samples(([samples.RightBrush]==i)&latchInds67).Cy3], [numTrials,size(brushSamples,2)]);
    brushSamplesA488 = reshape([samples(([samples.RightBrush]==i)&latchInds67).A488], [numTrials,size(brushSamples,2)]);
    plotSamples = (brushSamplesCy3(trial:numTrials:end)-blanks.Cy3(trial))./(brushSamplesA488(trial:numTrials:end) - blanks.A488(trial));
    normCy3 = (brushSamplesCy3./brushSamplesA488);
    normnormCy3 = normCy3./noQuenchVal;
    errorbar([brushSamples.LeftBrush], mean(1-normnormCy3), std(1-normnormCy3)/sqrt(3), ...
        '-o', 'DisplayName', strcat("Right Brushes ", num2str(i), ' nt') , 'LineWidth',2, 'MarkerSize',9, 'CapSize', 10);
    hold on
end
% noQuench = yline((samples(2).Cy3(trial)-blanks.Cy3(trial))/(samples(2).A488(trial) - blanks.A488(trial)), '-g','LineWidth',3, 'DisplayName','No Quenching');
mid = yline(1-midVal/noQuenchVal, '-r','LineWidth',3, 'DisplayName','Unbiased Quenching');
% rightOneLess = yline(1-s6_6/noQuenchVal, '-b','LineWidth',3, 'DisplayName','-1 latch bp Quenching');
% fullQuench = yline((samples(3).Cy3(trial)-blanks.Cy3(trial))/(samples(3).A488(trial) - blanks.A488(trial)), '-b','LineWidth',3, 'DisplayName','Full Quenching');
% title('Right Side Quenching vs Left Side Brush length', 'Interpreter','none')
xlabel('Left Brush Length')
xlim([-1 31])
ylim([-0.02 0.5])
xticks(0:5:30)
ylabel('Right Quenching')
grid on
legend('Position',[0.160625003576279 0.620833337058624 0.303749992847443 0.260833325882753])
set(gca, 'FontWeight', "bold", "FontSize", 16)
saveas(rightQLB, sprintf(strcat('plots/','Right Quench vs. Left Brush Trial %d.png'), trial))
end

% Left Quench Right Brush
leftQRB = figure('Position',[10 100 800 600]);
fullQuenchVal = (mean(samples(4).Cy5) - mean(blanks.Cy5)) / (mean(samples(4).A488) - mean(blanks.A488));
noQuenchVal = (mean(samples(2).Cy5) - mean(blanks.Cy5)) / (mean(samples(2).A488) - mean(blanks.A488));
midVal = (mean(samples(1).Cy5) - mean(blanks.Cy5)) / (mean(samples(1).A488) - mean(blanks.A488));
for i  = [0 5 10 20 30]
    % c = colororder;
    latchInds67 = ([samples.LeftLatch]==6)&([samples.RightLatch]==7);
    brushSamples = samples(([samples.LeftBrush]==i)&latchInds67);
    brushSamplesCy5 = reshape([samples(([samples.LeftBrush]==i)&latchInds67).Cy5], [numTrials,size(brushSamples,2)]);
    brushSamplesA488 = reshape([samples(([samples.LeftBrush]==i)&latchInds67).A488], [numTrials,size(brushSamples,2)]);
    plotVals = (brushSamplesCy5(trial:numTrials:end)-blanks.Cy5(trial))./(brushSamplesA488(trial:numTrials:end) - blanks.A488(trial));
    normCy5 = (brushSamplesCy5./brushSamplesA488);
    normnormCy5 = normCy5./noQuenchVal;
    errorbar([brushSamples.RightBrush], mean(1-normnormCy5), std(1-normnormCy5)/sqrt(3), ...
        '-o', 'DisplayName', strcat("Left Brushes ", num2str(i), ' nt') , 'LineWidth',2, 'MarkerSize',9, 'CapSize', 10);
    hold on
end
% noQuench = yline((samples(2).Cy5(trial)-blanks.Cy5(trial))/(samples(2).A488(trial) - blanks.A488(trial)), '-g','LineWidth',3, 'DisplayName','No Quenching');
mid = yline(1-midVal/noQuenchVal, '-r','LineWidth',3, 'DisplayName','Unbiased Quenching');
% leftOneMore = yline(1-s7_7/noQuenchVal, '-b','LineWidth',3, 'DisplayName','+1 latch bp Quenching');
% fullQuench = yline((samples(4).Cy5(trial)-blanks.Cy5(trial))/(samples(3).A488(trial) - blanks.A488(trial)), '-b','LineWidth',3, 'DisplayName','Full Quenching');
% title('Left Side Quenching vs Right Side Brush length', 'Interpreter','none')
xlabel('Right Brush Length')
xlim([-1 31])
ylim([-0.02 0.5])
xticks(0:5:30)
ylabel('Left Quenching')
grid on
legend('Position',[0.581875003576279 0.133333337058624 0.303749992847443 0.260833325882753])
set(gca, 'FontWeight', "bold", "FontSize", 16)
saveas(leftQRB, sprintf(strcat('plots/','Left Quench vs. Right Brush Trial %d.png'), trial))

% Left Quench Left Brush
leftQLB = figure('Position',[10 100 800 600]);
for i  = [0 5 10 20 30]
    % c = colororder;
    latchInds67 = ([samples.LeftLatch]==6)&([samples.RightLatch]==7);
    brushSamples = samples(([samples.RightBrush]==i)&latchInds67);
    brushSamplesCy5 = reshape([samples(([samples.RightBrush]==i)&latchInds67).Cy5], [numTrials,size(brushSamples,2)]);
    brushSamplesA488 = reshape([samples(([samples.RightBrush]==i)&latchInds67).A488], [numTrials,size(brushSamples,2)]);
    plotVals = (brushSamplesCy5(trial:numTrials:end)-blanks.Cy5(trial))./(brushSamplesA488(trial:numTrials:end) - blanks.A488(trial));
    normCy5 = (brushSamplesCy5./brushSamplesA488);
    normnormCy5 = normCy5./noQuenchVal;
    errorbar([brushSamples.LeftBrush], mean(1-normnormCy5), std(1-normnormCy5)/sqrt(3), ...
        '-o', 'DisplayName', strcat("Right Brushes ", num2str(i), ' nt') , 'LineWidth',2, 'MarkerSize',9, 'CapSize', 10);
    hold on
end
% noQuench = yline((samples(2).Cy5(trial)-blanks.Cy5(trial))/(samples(2).A488(trial) - blanks.A488(trial)), '-g','LineWidth',3, 'DisplayName','No Quenching');
mid = yline(1-midVal/noQuenchVal, '-r','LineWidth',3, 'DisplayName','Unbiased Quenching');
% leftOneMore = yline(1-s7_7/noQuenchVal, '-b','LineWidth',3, 'DisplayName','+1 latch bp Quenching');
% fullQuench = yline((samples(4).Cy5(trial)-blanks.Cy5(trial))/(samples(3).A488(trial) - blanks.A488(trial)), '-b','LineWidth',3, 'DisplayName','Full Quenching');
% title('Left Side Quenching vs Left Side Brush length', 'Interpreter','none')
xlabel('Left Brush Length')
xlim([-1 31])
ylim([-0.02 0.5])
xticks(0:5:30)
ylabel('Left Quenching')
grid on
legend('Location','northeast')
set(gca, 'FontWeight', "bold", "FontSize", 16)
saveas(leftQLB, sprintf(strcat('plots/','Left Quench vs. Left Brush Trial %d.png'), trial))