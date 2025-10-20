%This script will rename files.

%Write a script to change the names of the CDF files.

%Set the starting day of year.
startDoy = 10000;

%Set the ending day of year.
endDoy = 19999;

%Set the year.
year = 2023;
yearStr = num2str(year);

%Set the root file name.
rootFilename = 'cine8';

%Set the root directory.
rootDir = '/SS1/Drones/Data/Output/Drones/2024-11-28_19-04-27/NegativeFramePlots/';
fileStructure = dir(rootDir);

startPosition = 29;
endPosition = 26;

for f = 3 : length(fileStructure)
    fname = fileStructure(f).name;

    oldName = [rootDir, fname];
    newName = [rootDir, fname(1 : end - startPosition), '28', ... 
        fname(end - endPosition : end)];

    command = ['mv ', oldName, ' ', newName];
%    disp(command)
    status = system(command);
end

joe = 1;

% for doy = startDoy: endDoy
%     dayOfYearStr = num2str(doy, '%03d');
% 
%     %Determine the month and day of month for each day of year.
%     startDateVector = datevec(datenum(year, 0, doy));
%     month = startDateVector(2);
%     dayOfMonth = startDateVector(3);
%     monthStr = num2str(month, '%02d');
%     dayOfMonthStr = num2str(dayOfMonth, '%02d');
%     dirName = [rootDir, yearStr, '/L1/DayOfYear_', dayOfYearStr, '/'];
% 
%     oldFilename = [rootDir, rootFilename, yearStr, monthStr, dayOfMonthStr, '_', ...
%         dayOfYearStr, '_L2.png'];
%     newFilename = [rootDir, 'STP-H9_EPEE_BelowPeakSpectra', yearStr, monthStr, ...
%         dayOfMonthStr, '_', dayOfYearStr, '_L2.png'];
% 
%     oldName = [rootDir, rootFilename, num2str(doy, '%04d'), '.tif'];
%     newName = [rootDir, 'cine8', num2str(doy - 10000, '%04d'), '.tif'];
%     command = ['mv ', oldName, ' ', newName];
% %    disp(command)
%     status = system(command);
% %    disp(status)
% end