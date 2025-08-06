clear;
close all;

trial = 2;
numTrials = 3;
plotSlices = 0;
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


if plotSlices
%% Left Quench vs. Right Brush Length
leftQRightB = figure('Position',[10 100 800 600]);
for i = 1:size(samples,2)
    if samples(i).LeftLatch==6 && samples(i).RightLatch==7 && samples(i).LeftBrush==0
        scatter(samples(i).RightBrush, (samples(i).Cy5(trial)-blanks.Cy5(trial))/(samples(i).A488(trial) - blanks.A488(trial)), 80, 'ko', 'filled')
        hold on
    end
end
noQuench = yline((samples(2).Cy5(trial)-blanks.Cy5(trial))/(samples(2).A488(trial) - blanks.A488(trial)), '-g','LineWidth',3, 'DisplayName','No Quenching');
mid = yline((samples(1).Cy5(trial)-blanks.Cy5(trial))/(samples(1).A488(trial) - blanks.A488(trial)), '-r','LineWidth',3, 'DisplayName','Unbiased Quenching');
fullQuench = yline((samples(4).Cy5(trial)-blanks.Cy5(trial))/(samples(4).A488(trial) - blanks.A488(trial)), '-b','LineWidth',3, 'DisplayName','Full Quenching');
title('Left Side Fluorescence vs Right Brush length', 'Interpreter','none')
xlabel('Right Steric Brush Length')
xlim([-1 31])
% ylim([0 1.1])
xticks(0:5:30)
ylabel('Cy5/A488')
grid on
legend([noQuench mid fullQuench], 'Location','best')
set(gca, 'FontWeight', "bold", "FontSize", 16)
saveas(leftQRightB, sprintf('Left Quench vs. Right Brush Trial %d.png', trial))

%% Right Quenching vs. Left Brush Length
rightQLeftB = figure('Position',[10 100 800 600]);
for i = 1:size(samples,2)
    if samples(i).LeftLatch==6 && samples(i).RightLatch==7 && samples(i).LeftLatch==6 && samples(i).RightBrush==0
        scatter(samples(i).LeftBrush, (samples(i).Cy3(trial)-blanks.Cy3(trial))/(samples(i).A488(trial) - blanks.A488(trial)), 80, 'ko', 'filled')
        hold on
    end
end
noQuench = yline((samples(2).Cy3(trial)-blanks.Cy3(trial))/(samples(2).A488(trial) - blanks.A488(trial)), '-g','LineWidth',3, 'DisplayName','No Quenching');
mid = yline((samples(1).Cy3(trial)-blanks.Cy3(trial))/(samples(1).A488(trial) - blanks.A488(trial)), '-r','LineWidth',3, 'DisplayName','Unbiased Quenching');
fullQuench = yline((samples(3).Cy3(trial)-blanks.Cy3(trial))/(samples(3).A488(trial) - blanks.A488(trial)), '-b','LineWidth',3, 'DisplayName','Full Quenching');
title('Right Side Fluorescence vs Left Brush length', 'Interpreter','none')
xlabel('Left Steric Brush Length')
xlim([-1 31])
% ylim([0 1.1])
xticks(0:5:30)
ylabel('Cy3/A488')
grid on
legend([noQuench mid fullQuench], 'Location','best')
set(gca, 'FontWeight', "bold", "FontSize", 16)
saveas(rightQLeftB, sprintf('Right Quench vs. Left Brush Trial %d.png', trial))

%% Left Quench vs. Left Brush Length
leftQLeftB = figure('Position',[10 100 800 600]);
for i = 1:size(samples,2)
    if samples(i).LeftLatch==6 && samples(i).RightLatch==7 && samples(i).RightBrush==0
        scatter(samples(i).LeftBrush, (samples(i).Cy5(trial)-blanks.Cy5(trial))/(samples(i).A488(trial) - blanks.A488(trial)), 80, 'ko', 'filled')
        hold on
    end
end
noQuench = yline((samples(2).Cy5(trial)-blanks.Cy5(trial))/(samples(2).A488(trial) - blanks.A488(trial)), '-g','LineWidth',3, 'DisplayName','No Quenching');
mid = yline((samples(1).Cy5(trial)-blanks.Cy5(trial))/(samples(1).A488(trial) - blanks.A488(trial)), '-r','LineWidth',3, 'DisplayName','Unbiased Quenching');
fullQuench = yline((samples(4).Cy5(trial)-blanks.Cy5(trial))/(samples(4).A488(trial) - blanks.A488(trial)), '-b','LineWidth',3, 'DisplayName','Full Quenching');
title('Left Side Fluorescence vs Left Brush length', 'Interpreter','none')
xlabel('Left Steric Brush Length')
xlim([-1 31])
% ylim([0 1.1])
xticks(0:5:30)
ylabel('Cy5/A488')
grid on
legend([noQuench mid fullQuench], 'Location','best')
set(gca, 'FontWeight', "bold", "FontSize", 16)
saveas(leftQLeftB, sprintf('Left Quench vs. Left Brush Trial %d.png', trial))

%% Right Quenching vs. Right Brush Length
rightQRightB = figure('Position',[10 100 800 600]);
for i = 1:size(samples,2)
    if samples(i).LeftLatch==6 && samples(i).RightLatch==7 && samples(i).LeftBrush==0
        scatter(samples(i).RightBrush, (samples(i).Cy3(trial)-blanks.Cy3(trial))/(samples(i).A488(trial) - blanks.A488(trial)), 80, 'ko', 'filled')
        hold on
    end
end
noQuench = yline((samples(2).Cy3(trial)-blanks.Cy3(trial))/(samples(2).A488(trial) - blanks.A488(trial)), '-g','LineWidth',3, 'DisplayName','No Quenching');
mid = yline((samples(1).Cy3(trial)-blanks.Cy3(trial))/(samples(1).A488(trial) - blanks.A488(trial)), '-r','LineWidth',3, 'DisplayName','Unbiased Quenching');
fullQuench = yline((samples(3).Cy3(trial)-blanks.Cy3(trial))/(samples(3).A488(trial) - blanks.A488(trial)), '-b','LineWidth',3, 'DisplayName','Full Quenching');
title('Right Side Fluorescence vs Right Brush length', 'Interpreter','none')
xlabel('Right Steric Brush Length')
xlim([-1 31])
% ylim([0 1.1])
xticks(0:5:30)
ylabel('Cy3/A488')
grid on
legend([noQuench mid fullQuench], 'Location','best')
set(gca, 'FontWeight', "bold", "FontSize", 16)
saveas(rightQRightB, sprintf('Right Quench vs. Right Brush Trial %d.png', trial))


%% Left Quenching vs. Both Brush Length
leftQBothB = figure('Position',[10 100 800 600]);
for i = 1:size(samples,2)
    if samples(i).LeftLatch==6 && samples(i).RightLatch==7 && samples(i).LeftBrush==samples(i).RightBrush
        scatter(samples(i).RightBrush, (samples(i).Cy5(trial)-blanks.Cy5(trial))/(samples(i).A488(trial) - blanks.A488(trial)), 80, 'ko', 'filled')
        hold on
    end
end
noQuench = yline((samples(2).Cy5(trial)-blanks.Cy5(trial))/(samples(2).A488(trial) - blanks.A488(trial)), '-g','LineWidth',3, 'DisplayName','No Quenching');
mid = yline((samples(1).Cy5(trial)-blanks.Cy5(trial))/(samples(1).A488(trial) - blanks.A488(trial)), '-r','LineWidth',3, 'DisplayName','Unbiased Quenching');
fullQuench = yline((samples(4).Cy5(trial)-blanks.Cy5(trial))/(samples(4).A488(trial) - blanks.A488(trial)), '-b','LineWidth',3, 'DisplayName','Full Quenching');
title('Left Side Fluorescence vs Both Side Brush length', 'Interpreter','none')
xlabel('Both Side Steric Brush Length')
xlim([-1 31])
% ylim([0 1.1])
xticks(0:5:30)
ylabel('Cy5/A488')
grid on
legend([noQuench mid fullQuench], 'Location','best')
set(gca, 'FontWeight', "bold", "FontSize", 16)
saveas(leftQBothB, sprintf('Left Quench vs. Both Brush Trial %d.png', trial))

%% Right Quenching vs. Both Brush Length
rightQLeftB = figure('Position',[10 100 800 600]);
for i = 1:size(samples,2)
    if samples(i).LeftLatch==6 && samples(i).RightLatch==7 && samples(i).RightBrush==samples(i).LeftBrush
        scatter(samples(i).LeftBrush, (samples(i).Cy3(trial)-blanks.Cy3(trial))/(samples(i).A488(trial) - blanks.A488(trial)), 80, 'ko', 'filled')
        hold on
    end
end
noQuench = yline((samples(2).Cy3(trial)-blanks.Cy3(trial))/(samples(2).A488(trial) - blanks.A488(trial)), '-g','LineWidth',3, 'DisplayName','No Quenching');
mid = yline((samples(1).Cy3(trial)-blanks.Cy3(trial))/(samples(1).A488(trial) - blanks.A488(trial)), '-r','LineWidth',3, 'DisplayName','Unbiased Quenching');
fullQuench = yline((samples(3).Cy3(trial)-blanks.Cy3(trial))/(samples(3).A488(trial) - blanks.A488(trial)), '-b','LineWidth',3, 'DisplayName','Full Quenching');
title('Right Side Fluorescence vs Both Side Brush length', 'Interpreter','none')
xlabel('Both Sides Steric Brush Length')
xlim([-1 31])
% ylim([0 1.1])
xticks(0:5:30)
ylabel('Cy3/A488')
grid on
legend([noQuench mid fullQuench], 'Location','best')
set(gca, 'FontWeight', "bold", "FontSize", 16)
saveas(rightQLeftB, sprintf('Right Quench vs. Both Brush Trial %d.png', trial))
end



s6_6 = (samples(30).Cy3(trial)-blanks.CCy3(trial))/(samples(30).A488(trial) - blanks.CA488(trial)); % 06_06
s7_7 = (samples(32).Cy5(trial)-blanks.CCy5(trial))/(samples(32).A488(trial) - blanks.CA488(trial)); % 07_07
s7_6 = (samples(31).Cy5(trial)-blanks.CCy5(trial))/(samples(31).A488(trial) - blanks.CA488(trial)); % 07_06


if plotMultiSlices
% Right Quench Right Brush
rightQRB = figure('Position',[10 100 800 600]);
fullQuenchVal = (samples(3).Cy3(trial)-blanks.Cy3(trial))/(samples(3).A488(trial) - blanks.A488(trial));
noQuenchVal = (samples(2).Cy3(trial)-blanks.Cy3(trial))/(samples(2).A488(trial) - blanks.A488(trial));
midVal = (samples(1).Cy3(trial)-blanks.Cy3(trial))/(samples(1).A488(trial) - blanks.A488(trial));
for i  = [0 5 10 20 30]
    % c = colororder;
    latchInds67 = ([samples.LeftLatch]==6)&([samples.RightLatch]==7);
    brushSamples = samples(([samples.LeftBrush]==i)&latchInds67);
    brushSamplesCy3 = [samples(([samples.LeftBrush]==i)&latchInds67).Cy3];
    brushSamplesA488 = [samples(([samples.LeftBrush]==i)&latchInds67).A488];
    plotSamples = (brushSamplesCy3(trial:numTrials:end)-blanks.Cy3(trial))./(brushSamplesA488(trial:numTrials:end) - blanks.A488(trial));
    plot([brushSamples.RightBrush], 1-plotSamples/noQuenchVal, ...
        '-o', 'DisplayName', strcat("Left Brushes ", num2str(i), ' nt') , 'LineWidth',2, 'MarkerSize',9);
    hold on
end
% noQuench = yline(noQuenchVal, '-g','LineWidth',3, 'DisplayName','No Quenching');
mid = yline(1-midVal/noQuenchVal, '-r','LineWidth',3, 'DisplayName','Unbiased Quenching');
% rightOneLess = yline(1-s6_6/noQuenchVal, '-b','LineWidth',3, 'DisplayName','-1 latch bp Quenching');
% fullQuench = yline(fullQuenchVal, '-b','LineWidth',3, 'DisplayName','Full Quenching');
% title('Right Side Quenching vs Right Side Brush length', 'Interpreter','none')
xlabel('Right Brush Length')
xlim([-1 31])
ylim([-0.02 0.5])
xticks(0:5:30)
ylabel('Right Quenching')
grid on
legend('Location','best')
set(gca, 'FontWeight', "bold", "FontSize", 16)
saveas(rightQRB, sprintf('Right Quench vs. Right Brush Trial %d.png', trial))

% Right Quench Left Brush
rightQLB = figure('Position',[10 100 800 600]);
noQuenchVal = (samples(2).Cy3(trial)-blanks.Cy3(trial))/(samples(2).A488(trial) - blanks.A488(trial));
midVal = (samples(1).Cy3(trial)-blanks.Cy3(trial))/(samples(1).A488(trial) - blanks.A488(trial));
fullQuenchVal = (samples(3).Cy3(trial)-blanks.Cy3(trial))/(samples(3).A488(trial) - blanks.A488(trial));
for i  = [0 5 10 20 30]
    % c = colororder;
    latchInds67 = ([samples.LeftLatch]==6)&([samples.RightLatch]==7);
    brushSamples = samples(([samples.RightBrush]==i)&latchInds67);
    brushSamplesCy3 = [samples(([samples.RightBrush]==i)&latchInds67).Cy3];
    brushSamplesA488 = [samples(([samples.RightBrush]==i)&latchInds67).A488];
    plotSamples = (brushSamplesCy3(trial:numTrials:end)-blanks.Cy3(trial))./(brushSamplesA488(trial:numTrials:end) - blanks.A488(trial));
    plot([brushSamples.LeftBrush], 1-plotSamples/noQuenchVal, ...
        '-o', 'DisplayName', strcat("Right Brushes ", num2str(i), ' nt') , 'LineWidth',2, 'MarkerSize',9);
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
saveas(rightQLB, sprintf('Right Quench vs. Left Brush Trial %d.png', trial))
end

% Left Quench Right Brush
leftQRB = figure('Position',[10 100 800 600]);
noQuenchVal = (samples(2).Cy5(trial)-blanks.Cy5(trial))/(samples(2).A488(trial) - blanks.A488(trial));
midVal = (samples(1).Cy5(trial)-blanks.Cy5(trial))/(samples(1).A488(trial) - blanks.A488(trial));
fullQuenchVal = (samples(4).Cy5(trial)-blanks.Cy5(trial))/(samples(3).A488(trial) - blanks.A488(trial));
for i  = [0 5 10 20 30]
    % c = colororder;
    latchInds67 = ([samples.LeftLatch]==6)&([samples.RightLatch]==7);
    brushSamples = samples(([samples.LeftBrush]==i)&latchInds67);
    brushSamplesCy5 = [samples(([samples.LeftBrush]==i)&latchInds67).Cy5];
    brushSamplesA488 = [samples(([samples.LeftBrush]==i)&latchInds67).A488];
    plotVals = (brushSamplesCy5(trial:numTrials:end)-blanks.Cy5(trial))./(brushSamplesA488(trial:numTrials:end) - blanks.A488(trial));
    plot([brushSamples.RightBrush], 1-plotVals/noQuenchVal, ...
        '-o', 'DisplayName', strcat("Left Brushes ", num2str(i), ' nt') , 'LineWidth',2, 'MarkerSize',9);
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
saveas(leftQRB, sprintf('Left Quench vs. Right Brush Trial %d.png', trial))

% Left Quench Left Brush
leftQLB = figure('Position',[10 100 800 600]);
noQuenchVal = (samples(2).Cy5(trial)-blanks.Cy5(trial))/(samples(2).A488(trial) - blanks.A488(trial));
midVal = (samples(1).Cy5(trial)-blanks.Cy5(trial))/(samples(1).A488(trial) - blanks.A488(trial));
fullQuenchVal = (samples(4).Cy5(trial)-blanks.Cy5(trial))/(samples(3).A488(trial) - blanks.A488(trial));
for i  = [0 5 10 20 30]
    % c = colororder;
    latchInds67 = ([samples.LeftLatch]==6)&([samples.RightLatch]==7);
    brushSamples = samples(([samples.RightBrush]==i)&latchInds67);
    brushSamplesCy5 = [samples(([samples.RightBrush]==i)&latchInds67).Cy5];
    brushSamplesA488 = [samples(([samples.RightBrush]==i)&latchInds67).A488];
    plotVals = (brushSamplesCy5(trial:numTrials:end)-blanks.Cy5(trial))./(brushSamplesA488(trial:numTrials:end) - blanks.A488(trial));
    plot([brushSamples.LeftBrush], 1-plotVals/noQuenchVal, ...
        '-o', 'DisplayName', strcat("Right Brushes ", num2str(i), ' nt') , 'LineWidth',2, 'MarkerSize',9);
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
saveas(leftQLB, sprintf('Left Quench vs. Left Brush Trial %d.png', trial))

%% 3D Scatter
bothB3D = figure('Position',[10 100 1000 600]);
for i = 1:size(samples,2)
    if samples(i).LeftLatch==6 && samples(i).RightLatch==7
        scatter3(samples(i).RightBrush,samples(i).LeftBrush, (samples(i).Cy3(trial)-blanks.Cy3(trial))/(samples(i).A488(trial) - blanks.A488(trial)), 'SizeData', 150, 'MarkerFaceColor',[0 0.7 0], 'MarkerEdgeColor','none', 'DisplayName','Left Quenching')
        scatter3(samples(i).RightBrush,samples(i).LeftBrush, (samples(i).Cy5(trial)-blanks.Cy5(trial))/(samples(i).A488(trial) - blanks.A488(trial)), 'SizeData', 150,'MarkerFaceColor',[0.9 0 0], 'MarkerEdgeColor','none', 'DisplayName','Right Quenching')
        hold on
    end
end
x = 0:30:30;
[X, Y] = meshgrid(x);
% surf(X,Y, (samples(2).Cy3(1)-blanks.Cy3(1))/(samples(2).A488(1) - blanks.A488(1))*ones(size(X)), 'FaceColor',[0 0.7 0], 'FaceAlpha', 0.9)
% surf(X,Y, (samples(2).Cy5(1)-blanks.Cy5(1))/(samples(2).A488(1) - blanks.A488(1))*ones(size(X)), 'FaceColor',[0.9 0 0], 'FaceAlpha', 0.9)
% 
% surf(X,Y, (samples(3).Cy3(1)-blanks.Cy3(1))/(samples(3).A488(1) - blanks.A488(1))*ones(size(X)), 'FaceColor',[0 0.7 0], 'FaceAlpha', 0.9)
% surf(X,Y, (samples(4).Cy5(1)-blanks.Cy5(1))/(samples(4).A488(1) - blanks.A488(1))*ones(size(X)), 'FaceColor',[0.9 0 0], 'FaceAlpha', 0.9)

% surf(X,Y, (samples(30).Cy3(trial)-blanks.CCy3(trial))/(samples(30).A488(trial) - blanks.CA488(trial))*ones(size(X)), 'FaceColor',[0 0.7 0], 'FaceAlpha', 0.9) % 06_06
% surf(X,Y, (samples(32).Cy5(trial)-blanks.CCy5(trial))/(samples(32).A488(trial) - blanks.CA488(trial))*ones(size(X)), 'FaceColor',[0.9 0 0], 'FaceAlpha', 0.9) % 07_07

% surf(X,Y, (samples(31).Cy5(trial)-blanks.CCy5(trial))/(samples(31).A488(trial) - blanks.CA488(trial))*ones(size(X)), 'FaceColor',[0.9 0 0], 'FaceAlpha', 0.9) % 07_06
% surf(X,Y, (samples(31).Cy3(trial)-blanks.CCy3(trial))/(samples(31).A488(trial) - blanks.CA488(trial))*ones(size(X)), 'FaceColor',[0 0.7 0], 'FaceAlpha', 0.9) % 07_06


title('Relative Fluorescence Intensity vs. Brush length', 'Interpreter','none')
xlabel('Right Steric Brush Length')
ylabel('Left Steric Brush Length')
xlim([-10 40])
ylim([-10 40])
% zlim([0.4 1.1])
xticks(0:5:30)
yticks(0:5:30)
zlabel('CyX/A488')
grid on
rightBless = surf(X,Y, (samples(1).Cy3(trial)-blanks.Cy3(trial))/(samples(1).A488(trial) - blanks.A488(trial))*ones(size(X)), 'FaceColor',[0 0.7 0], 'FaceAlpha', 0.2);
leftBless = surf(X,Y, (samples(1).Cy5(trial)-blanks.Cy5(trial))/(samples(1).A488(trial) - blanks.A488(trial))*ones(size(X)), 'FaceColor',[0.9 0 0], 'FaceAlpha', 0.2);
legend([leftBless rightBless], {'Left Brushless', 'Right Brushless'})
view(125, 20)
set(gca, 'FontWeight', "bold", "FontSize", 20)
saveas(bothB3D, sprintf('3D Scatter Trial %d.png', trial))