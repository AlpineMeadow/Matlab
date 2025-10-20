%This script will change the mode of files.

%Write a script to change the mode of the VC.39 files.

%Set the starting day of year.
startDoy = 1;

%Set the ending day of year.
endDoy = 365;

%Set the year.
year = 2022;
yearStr = num2str(year);

%Set the root directory.
rootDir = ['/SS1/STPSat-6/SEED/', yearStr, '/Raw/DayOfYear_']; 

for day = startDoy : endDoy
    dayStr = num2str(day, '%03d');
    command = ['chmod -x ', rootDir, dayStr, '/*'];
%    disp(command)
    status = system(command);

end
