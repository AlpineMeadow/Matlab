function [halfMax, fullWidth, maxCurrent, maxEnergy, maxMinIndex, ...
            minMaxIndex] = getFWHM(x, y)

%This function will determine, in general, the full width of a function at
%its half max value.
%Matlab will ignore NaN values in calculating the maximum value.

%The function returns the following values.
%halfMax : The value of 1/2 of the y input.
%fullWidth : The width of the function in terms of the x input.
%maxCurrent : The value of the maximum y.
%maxEnergy : The value of the x coordinate corresponding to the maximum y.
%maxMinIndex : The maximum index value for the minimum half max value.
%minMaxIndex : The minimum index value for the maximum half max value.

%First find the maximum of y.
maxCurrent = max(y);

%Find the half maximum value.
halfMax = 0.5*maxCurrent;

%Find the maximum indices.  Here we assume that we have multiple indices.
maxIndices = find(y == maxCurrent);

%Find the average maximum index.  We want this value because we are going
%to find the half maximum value on either side of this average maximum
%index.  
averageMaxIndex = round(mean(maxIndices));

%Find the energy corresponding to the maximum current.
maxEnergy = x(averageMaxIndex);

%Find the left side(minimum) index of the half max value.
minimumValueIndex = find(y(1 : averageMaxIndex) <= halfMax);

%Find the average minimum index.  We assume that there are multiple half
%max values.  In principle this should not happen but its data.
maxMinIndex = minimumValueIndex(end);

%Find the right side(maximum) index of the half max value.  We need to add
%on the averageMaxIndex because Matlab creates a new vector and finds the
%indicec off of that new vector.  I am not sure what Matlab is doing
%because when I look at the indices they are shifted by 1 larger so I will
%subtract 1 from the final index.
maximumValueIndex = find(y(averageMaxIndex : end) <= halfMax) + ...
                averageMaxIndex - 1;

%Find the average maximum index.  We assume that there are multiple half
%max values.  In principle this should not happen but its data.
minMaxIndex = maximumValueIndex(1);

%Find the full width using the average half max indices.
fullWidth = x(minMaxIndex) - x(maxMinIndex);

end  %End of the function getFWHM.m