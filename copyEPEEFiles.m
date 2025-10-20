%This script will copy files to a single destination so that they can be
%more easily moved onto teams.

%Set up the days of the mission.
days2023 = 80 : 365;
days2024 = [1 : 85 87 : 112];
year2023 = 2023*ones(1, length(days2023));
year2024 = 2024*ones(1, length(days2024));
days = [days2023 days2024];
%days = 1:223;
years = [year2023 year2024];

%Set the root file name.
rootFilename = 'STP-H9_EPEE_';

%Set the data level value.
dataLevel = '/L2/DayOfYear_';

%Set the root directory.
rootDir = '/SS1/STP-H9/EPEE/';

for mdn = 1 : length(days)

    doy = days(mdn);
    startDayOfYear = doy;
    endDayOfYear = doy;
    year = years(mdn);
    yearStr = num2str(year, '%4d');

    dayOfYearStr = num2str(doy, '%03d');

    %Determine the month and day of month for each day of year.
    startDateVector = datevec(datenum(year, 0, doy));
    month = startDateVector(2);
    dayOfMonth = startDateVector(3);
    monthStr = num2str(month, '%02d');
    dayOfMonthStr = num2str(dayOfMonth, '%02d');
    dirName = [rootDir, yearStr, dataLevel, dayOfYearStr, '/'];

    oldLocation = [dirName, rootFilename, yearStr, monthStr, dayOfMonthStr, '_', ...
        dayOfYearStr, '_L2_V2.nc'];
    newLocation = '/SS1/STP-H9/EPEE/';
    
    command = ['cp ', oldLocation, ' ', newLocation];
%    disp(command)
        
    status = system(command);
end  %End of for loop - for doy = startDoy : endDoy