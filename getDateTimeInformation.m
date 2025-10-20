function info = getDateTimeInformation(info, p)

%This function will get the date and time information and put it into the
%information structure.  This function is called by
%generateInformationStructure.m

%Get the start and end times.
startHour = p.Results.startHour;
startMinute = p.Results.startMinute;
startSecond = p.Results.startSecond;
endHour = p.Results.endHour;
endMinute = p.Results.endMinute;
endSecond = p.Results.endSecond;

%Fill the start and end times and strings.
info.startSecond = startSecond;
info.startSecondStr = num2str(startSecond, '%02d'); 
info.startMinute = startMinute; 
info.startMinuteStr = num2str(startMinute, '%02d');
info.startHour = startHour;
info.startHourStr = num2str(startHour, '%02d'); 
info.endHour = endHour;
info.endHourStr = num2str(endHour, '%02d');
info.endMinute = endMinute;
info.endMinuteStr = num2str(endMinute, '%02d');
info.endSecond = endSecond;
info.endSecondStr = num2str(endSecond, '%02d');

%Take care of the year and day of year
startYear = p.Results.startYear;
startDayOfYear = p.Results.startDayOfYear;
endYear = p.Results.endYear;
endDayOfYear = p.Results.endDayOfYear;

info.startYear = startYear;
info.startYearStr = num2str(startYear);
info.startDayOfYear = startDayOfYear;
info.startDayOfYearStr = num2str(startDayOfYear, '%03d');
info.endYear = endYear;
info.endYearStr = num2str(endYear);
info.endDayOfYear = endDayOfYear;
info.endDayOfYearStr = num2str(endDayOfYear, '%03d');

%Determine the month and day of month for each day of year.
%startDateVector = datevec(datenum(startYear, 0, startDayOfYear));
startDateTime = datetime(startYear, 1, startDayOfYear);
startMonth = startDateTime.Month;
startDayOfMonth = startDateTime.Day;
endDateTime = datetime(endYear, 1, endDayOfYear);
endMonth = endDateTime.Month;
endDayOfMonth = endDateTime.Day;

info.startMonth = startMonth;
info.startMonthStr = num2str(startMonth, '%02d');
info.startDayOfMonth = startDayOfMonth;
info.startDayOfMonthStr = num2str(startDayOfMonth, '%02d');
info.endMonth = endMonth;
info.endMonthStr = num2str(endMonth, '%02d');
info.endDayOfMonth = endDayOfMonth;
info.endDayOfMonthStr = num2str(endDayOfMonth, '%02d');

%Lets write a month string.  Matlab has a way to do this
startMonthName = string(datetime(startYear, startMonth, ...
    startDayOfMonth), 'MMMM');
info.startMonthName = startMonthName;
endMonthName = string(datetime(endYear, endMonth, endDayOfMonth), 'MMMM');
info.endMonthName = endMonthName;

%Generate a date string.
info.startDateStr = [info.startYearStr, info.startMonthStr, ...
    info.startDayOfMonthStr];
info.endDateStr = [info.endYearStr, info.endMonthStr, ...
    info.endDayOfMonthStr];

%Now lets generate a datetime value for the starting and ending times. 
startDt = datetime([info.startYearStr, ' ', info.startMonthStr, ...
    ' ', info.startDayOfMonthStr, ' ', info.startHourStr, ':', ...
    info.startMinuteStr, ':', info.startSecondStr], 'InputFormat', ...
    'yyyy MM dd HH:mm:ss');
    
endDt = datetime([info.endYearStr, ' ', info.endMonthStr, ' ', ...
    info.endDayOfMonthStr, ' ', info.endHourStr, ':', info.endMinuteStr, ...
    ':', info.endSecondStr], 'InputFormat', 'yyyy MM dd HH:mm:ss');

info.startDt = startDt;
info.endDt = endDt;

%Add in the epoch time data.
epochYear = 1980;
epochMonth = 1;
epochDayOfMonth = 6;
epochHour = 0;
epochMinute = 0;
epochSecond = 0.0;

info.epochYear = epochYear;
info.epochMonth = epochMonth;
info.epochDayOfMonth = epochDayOfMonth;
info.epochHour = epochHour;
info.epochMinute = epochMinute;
info.epochSecond = epochSecond;

end  %End of the function getDateTimeInformation.m