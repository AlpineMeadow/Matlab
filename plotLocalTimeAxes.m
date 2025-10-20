function plotLocalTimeAxes(ax, time)

%This function will plot the local time as well as the UTC time axes for
%plots that contain the time element.  This function will work for either
%SEED or EPEE data.  However, it is set up solely for plotting a single
%days worth of data. 

%
% Inputs : 
%          ax : The Matlab axes handle.
%          time : A vector of times.  These will typically be in datetime
%                 format but can be in other types as well.  
%
% Outputs :
%         There are no outputs as this just plots the axes.
%

%Set up the x-axis tick labels and limits.
xTickLabels = {[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, ...
	16, 17, 18, 19, 20, 21, 22, 23, 0]};

xLimValues = [time(1), time(end)];


additionalAxisTicks = {[18 19 20 21 22 23 0 1 2 3 4 5 6 7 8 9 10 ...
    11 12 13 14 15 16 17 18]};

% Set up multi-line ticks
allTicks = [cell2mat(xTickLabels'); cell2mat(additionalAxisTicks')];
	
tickLabels = compose('%4d\\newline%4d', allTicks(:).');
% The %4d adds space to the left so the labels are centered.
% You'll need to add "%.1f\\newline" for each row of labels (change
% formatting as needed).
% Alternatively, you can use the flexible line below that works with any
% number of rows but uses the same formatting for all rows.
% tickLabels = compose(repmat('%.2f\\newline',1,size(allTicks,1)),
% allTicks(:).');

% Decrease axis height & width to make room for labels
ax.Position(3:4) = ax.Position(3:4) * .75; % Reduced to 75%
ax.Position(2) = ax.Position(2) + .2;  % move up

% Add x tick labels
set(ax, 'XTickLabel', tickLabels, 'TickDir', 'out', ...
    'XTickLabelRotation', 0)

% Define each row of labels
ax2 = axes('Position',[sum(ax.Position([1,3]))*1.08, ...
    ax.Position(2), .02, 0.001]);
linkprop([ax,ax2],{'TickDir','FontSize'});

axisLabels = {'Hours(UTC)', 'Hours(LT)'}; % one for each x-axis
set(ax2,'XTick',0.5,'XLim',[0,1],'XTickLabelRotation',0, 'XTickLabel', ...
    strjoin(axisLabels,'\\newline'))
ax2.TickLength(1) = 0.2; % adjust as needed to align ticks between the two axes

end  %End of the function plotLocalTimeAxes.m