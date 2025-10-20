%This script will copy SEED files to a single destination so that they can be
%more easily moved onto teams.


year = 2025;
startDayOfYear = 1;
endDayOfYear = 223;

%Set the root file name.
rootFilename = 'STPSat-6_Falcon_SEED-L1_';

%Set the data level value.
dataLevel = '/L1/DayOfYear_';

%Set the root directory.
rootDir = '/SS1/STPSat-6/SEED/';

for doy = startDayOfYear : endDayOfYear

    [month, dayOfMonth] = doyYear2MonthDay(year, doy);

    yearStr = num2str(year, '%4d');
    dayOfYearStr = num2str(doy, '%03d');
    monthStr = num2str(month, '%02d');
    dayOfMonthStr = num2str(dayOfMonth, '%02d');


    dirName = [rootDir, yearStr, dataLevel, dayOfYearStr, '/'];

    oldLocation1 = [dirName, rootFilename, yearStr, monthStr, dayOfMonthStr, '_', ...
         'v01.cdf'];
    oldLocation2 = [dirName, rootFilename, yearStr, monthStr, dayOfMonthStr, '_', ...
         'v02.cdf'];
    newLocation = ['/SS1/STPSat-6/SEED/', yearStr, '/'];
%    disp(oldLocation)
    
    command1 = ['cp ', oldLocation1, ' ', newLocation];
    command2 = ['cp ', oldLocation2, ' ', newLocation];

%    disp(command)
    status = system(command1);
    status = system(command2);

end  %End of for loop - for doy = startDoy : endDoy

joe =1;
