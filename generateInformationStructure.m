function info = generateInformationStructure(instrument, varargin)

%We want to have the option to input the mission day of year.  
%Start with declaring an input parser handle.
p = inputParser;

addRequired(p, 'instrument');

%Handle the instrument information.
info.Instrument = instrument;

%Set the path to where the information structure files are stored.
generalInfoPath = '/SS1/Matlab/';
info.generalInfoPath = generalInfoPath;

%Add various physical constants to the information structure.
info = getPhysicalConstantsInformation(info);

%Set up the color bar axis range for making spectrogram plots.
cAxisLow = 6;
cAxisHigh = 8;

info.cAxisLow = cAxisLow;
info.cAxisHigh = cAxisHigh;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%Set up a test to see if the input value is a valid scalar(not array)
%positive integer.
validScalarPosInteger = @(x) isnumeric(x) && isscalar(x) ...
    && (x >= 0) && (mod(x, 1) == 0);

%Set up a test to see if the input value is a valid scalar(not array)
%positive number.
validScalarPosNum = @(x) isnumeric(x) && isscalar(x) && (x >= 0);

%Now handle the instrument specific information cases.  These values are
%completely position dependent.  You need to have these ordered exactly the
%same as they are input into this function!!!!
if strcmp(instrument, 'SEED')

    addRequired(p, 'startDayOfYear', validScalarPosInteger);
    addRequired(p, 'startYear', validScalarPosInteger);
    addRequired(p, 'startHour', validScalarPosInteger);
    addRequired(p, 'startMinute', validScalarPosInteger);
    addRequired(p, 'startSecond', validScalarPosNum);
    addRequired(p, 'endDayOfYear', validScalarPosInteger);
    addRequired(p, 'endYear', validScalarPosInteger);
    addRequired(p, 'endHour', validScalarPosInteger);
    addRequired(p, 'endMinute', validScalarPosInteger);
    addRequired(p, 'endSecond', validScalarPosNum);
    addRequired(p, 'startEnergyBinNumber', validScalarPosInteger);
    addRequired(p, 'startEnergy', validScalarPosNum);
    addRequired(p, 'endEnergy', validScalarPosNum);
    addRequired(p, 'numEnergyBinsToSum', validScalarPosInteger);    
    addRequired(p, 'numTimeBinsToSum', validScalarPosInteger);
    addRequired(p, 'numTimeStepsToSkip', validScalarPosInteger);
    addRequired(p, 'CDFDataVersionNumber', validScalarPosNum);

    %Now parse the input arguments.
    parse(p, instrument, varargin{:});

    %Fill the info structure with the date and time information.
    info = getDateTimeInformation(info, p);

    startEnergyBinNumber = p.Results.startEnergyBinNumber;
    startEnergy = p.Results.startEnergy;
    endEnergy = p.Results.endEnergy;
    numEnergyBinsToSum = p.Results.numEnergyBinsToSum;
    numTimeBinsToSum = p.Results.numTimeBinsToSum;
    numTimeStepsToSkip = p.Results.numTimeStepsToSkip;
    CDFDataVersionNumber = p.Results.CDFDataVersionNumber;

    %Here is a list of the bad days of year for 2022 in mission day numbers.
    badDays2022 = DNToMDN([16, 23, 75, 76, 85, 135, 136, 137, 138, 200, 201, ...
        202, 272, 299, 320, 321, 322, 323, 324, 325, 326, 327, 328, 329, ...
        330, 347, 348], 2022);

    %These are the bad days in 2023.
    badDays2023 = DNToMDN([22, 27, 28, 101, 102, 129, 131, 132, 133, ...
        134, 135, 136, 137, 138, 139, 140, 144, 145, 146, 147, 148, ...
        149, 150, 151, 161, 162, 163, 164, 165, 166, 167, 191, 191, ...
        192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, ...
        204, 205, 206, 207, 208, 209, 210, 332], 2023);

    %These are the bad days in 2024.
    badDays2024 = DNToMDN([154, 155, 156, 157, 158, 159, 160, 161, ...
    162, 163, 164, 165, 166, 167, 168, 184, 185, 186, 187, 188, 189, ...
    271, 272, 298, 299, 300, 301, 324, 325, 326, 327, 328, 329, ...
    351, 352, 353, 354, 355, 356], 2024);

    %These are the bad days in 2025.
    badDays2025 = DNToMDN([1, 2, 3, 4, 15, 16, 17, 18, 35, 71, 141, ...
    142, 143, 144, 145, 154, 155, 165, 166, 167, 168], 2025);

    %Combine all of the bad days into one single vector.
    badDays = [badDays2022, badDays2023, badDays2024, badDays2025];
    
    info.SEEDBadDays = badDays;
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%  Directory Information  %%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    rootDir = '/SS1/STPSat-6/';
    info.dosimeterRootDir = [rootDir, 'Dosimeter/'];
    info.dosimeterPlotDir = [rootDir, 'Plots/Dosimeter/'];
    info.temperatureRootDir = [rootDir, 'Temperature/'];
    info.temperaturePlotDir = [rootDir, 'Plots/Temperature/'];
    info.SEEDRootDir = [rootDir, 'SEED/'];
    info.SEEDPlotDir = [rootDir, 'Plots/SEED/'];
    info.STPSat6RootDir = rootDir;
    info.MatlabPath = '/SS1/Matlab/';

    %Make a string that contains the path and instrument as well as the
    %year.
    fillStr = [rootDir, instrument, '/', info.startYearStr];

    info.rawFilesPath = [fillStr, '/Raw/DayOfYear_', ...
            info.startDayOfYearStr, '/'];

    info.rawFilesPathSTP6 = [fillStr, '/Raw/DayOfYear_', ...
            info.startDayOfYearStr, '/STP6*'];

    info.L0FilesPath = [fillStr, '/L0/DayOfYear_', ...
            info.startDayOfYearStr, '/'];

    info.L0FilesPathSTP6 = [fillStr, '/L0/DayOfYear_', ...
            info.startDayOfYearStr, '/STP6*'];

    info.L1FilesPath = [fillStr, '/L1/DayOfYear_', ...
            info.startDayOfYearStr, '/'];

    info.L1RootPath = [fillStr, '/L1/DayOfYear_'];

    info.L0OutputDir = [fillStr, '/L0/DayOfYear_', ...
            info.startDayOfYearStr, '/'];
    info.L1OutputDir = [fillStr, '/L1/DayOfYear_', ...
            info.startDayOfYearStr, '/'];

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%  Instrument Information %%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %Set out the starting day of year and year for the mission(that is, the
    %time we started getting data).
    firstLightYear = 2022;
    firstLightDayOfYear = 15;
    firstLightMonth = 1;
    firstLightDayOfMonth = 15;

    info.firstLightYear = firstLightYear;
    info.firstLightDayOfYear = firstLightDayOfYear;
    info.firstLightMonth = firstLightMonth;
    info.firstLightDayOfMonth = firstLightDayOfMonth;

    info.Host = 'STPSat-6';
    info.Instrument = 'SEED';

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%  Dosimeter Information %%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %We need to input the counts to rads conversion factors for each channel.
    %The relevant values from the paper are :
    %Channel 0(Our channel 1) : 1051.7 Counts/mRad = 1.0517e6 Counts/Rad.
    %Channel 1(Our channel 2) : 4206.7 Counts/Rad.
    %Channel 2(Our channel 3) : 16.1 Counts/Rad.
    %Channel 3(Our channel 4) : 37.9 Counts/kRad = 3.79e-2 Counts/Rad.
    %We believe that due to how the instrument was built that these values
    %are not correct and have determined others.

    %Let's make some conversion factors.  These values convert the counts
    %into Rads.  These are determined from the data itself.
    DosimeterChannel1CountsToRads = 1.0/2.47919e6;
    DosimeterChannel2CountsToRads = 1.0/9916.78;
    DosimeterChannel3CountsToRads = 1.0/37.98;
    DosimeterChannel4CountsToRads = 1.0/8.925e-2;  %We will not use.

    info.DosimeterChannel1CountsToRads = DosimeterChannel1CountsToRads;
    info.DosimeterChannel2CountsToRads = DosimeterChannel2CountsToRads;
    info.DosimeterChannel3CountsToRads = DosimeterChannel3CountsToRads;
    info.DosimeterChannel4CountsToRads = DosimeterChannel4CountsToRads;

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%  SEED Information %%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    info.numEnergyBinsToSum = numEnergyBinsToSum;
    info.startEnergyBinNumber = startEnergyBinNumber;

    %Let's generate the energy bins.
    energyBins = generateSEEDEnergyBins(startEnergyBinNumber, ...
        numEnergyBinsToSum);

    %Set the energy bins into the info structure.
    info.energyBins = energyBins;
    info.deltaE = 0.1465*numEnergyBinsToSum;

    %Get the starting and ending energies.
    info.startEnergy = startEnergy;
    info.endEnergy = endEnergy;

    %Determine the geometric factor.  Units are cm^2 ster.
    g = getSEEDGeometricFactor(energyBins);

    %Set the geometric factor into the info structure.
    info.g = g;

    %Determine the geometric factor width.
    deltaG = 0.5e-6;  %Units are in cm^2 ster.
    info.deltaG = deltaG;

    %Set the azimuthal angle of acceptance.  This is in units of degrees
    %and is taken from the Cress paper.  Since the aperature is perfectly
    %circular the azimuth and elevation angles will be the same.
    azimuthalAngleOfAcceptance = 20.4;
    info.azimuthalAngleOfAcceptance = azimuthalAngleOfAcceptance;

    %Set the elevation angle of acceptance.  This is in units of degrees
    %and is taken from the Cress paper.  Since the aperature is perfectly
    %circular the azimuth and elevation angles will be the same.
    elevationAngleOfAcceptance = 20.4;
    info.elevationAngleOfAcceptance = elevationAngleOfAcceptance;

    %Set the instrument delta t.  Here we assume that it is 1/2 of the
    %smallest division in the data.  The data were taken over an interval
    %of 15.0 seconds.  Therefore lets set the delta t to be 0.5 seconds.
    SEEDDeltaT = 7.5;
    info.SEEDDeltaT = SEEDDeltaT;

    %We have compared our data to the GOES MPS-HI instrument.  In the
    %end we have decided that we will offer the original data multiplied by
    %a correction factor as a second version of the data.  The correction
    %factor was determined to be the average of our two separate results,
    %one from the 73 keV data and one from the 128 keV data.
    correctionFactor73 = 0.22;
    correctionFactor129 = 0.24;
    averageCorrectionFactor = 0.23;
    info.SEEDCorrectionFactor = averageCorrectionFactor;

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%  Spacecraft Information %%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %Spacecraft distance.  This value is not quite accurate since the space
    %craft varies in its orbit.  
    spacecraftDistance = 37418000;  %Distance in meters from center of Earth. 

    %Spacecraft orbital period.  This value also is not quite accurate
    %since the space craft varies in orbit.
    spacecraftPeriod = 86167.51;  %Period is given in seconds.

    %Spacecraft velocity.  Just distance divided by period. Speed is given
    %in meters/second.
    spacecraftVelocity = 2.0*pi*spacecraftDistance/spacecraftPeriod;

    info.spacecraftDistance = spacecraftDistance;
    info.spacecraftPeriod = spacecraftPeriod;
    info.spacecraftVelocity = spacecraftVelocity;

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%  Time Information %%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %Set the sample time.  This is correct for both the SEED data as well
    %as the Dosimeter data.
    timeBinWidth = 15.0;  %Units are in seconds.
    info.timeBinWidth = timeBinWidth;
    info.numTimeStepsToSkip = numTimeStepsToSkip;

    %Determine the time bin width.
    deltaT = 1.0;  %Units are in seconds.
    info.deltaT = deltaT;

    %Set up the Mission day of year information.
    startMissionDayNumber = DNToMDN(info.startDayOfYear, info.startYear);
    endMissionDayNumber = DNToMDN(info.endDayOfYear, info.endYear);

    info.startMissionDayNumber = startMissionDayNumber;
    info.endMissionDayNumber = endMissionDayNumber;

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%  NASA CDF Information  %%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %Handle the CDF version number field.
    info.CDFDataVersionNumber = CDFDataVersionNumber;

    CDFMasterFilename = [info.STPSat6RootDir, 'CDF/', 'STPSat-6_SPDF.cdf'];
    info.CDFMasterFilename = CDFMasterFilename;

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%  Auxilliary Data Info  %%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    DstFilename = ...
        '/SS1/STPSat-6/AncillaryData/Dst/DstData20220101-20230301.txt';
    info.DstFilename = DstFilename;

    %Get the Dst index for a given set of days.  The inputs are start year,
    %start day of year and start hour as well as the end year, end day of
    %year and end hour.
    DstIndex = getDstIndex(info);

    info.DstIndex = DstIndex;

    %Get the Kp and Ap indices.
    KpApFilename = ...
        '/SS1/STPSat-6/AncillaryData/KpAp/KpApIndex20220101-20230404.txt';
    info.KpApFilename = KpApFilename;

    KpApIndex = getKpApIndex(info);
    info.KpApIndex = KpApIndex;

    %Get the ACE electron flux data.
    %ACEElectronFlux = getACEElectronFlux(info, startYear, startDayOfYear, ...
    %    startHour, endYear, endDayOfYear, endHour);
    %info.ACEElectronFlux = ACEElectronFlux;

    %Get the ACE Magnetic field data.
    %ACEB = getACEB(info, startYear, startDayOfYear, startHour, ...
    %    endYear, endDayOfYear, endHour);
    %info.ACEB = ACEB;

    % AEFilename = '/SS1/STPSat-6/AncillaryData/AE/AEData20220101-20230301.txt';
    % info.AEFilename = AEFilename;

    % %Get the AE index for the given set of days.  The inputs are start year,
    % %start day of year and start hour as well as the end year, end day of year
    % %and end hour.
    % AEIndex = getAEIndex(info, startYear, startDayOfYear, startHour, ...
    %     endYear, endDayOfYear, endHour);
    %
    % info.AEIndex = AEIndex;

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%  Plotting Parameters   %%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %Set some plotting parameters, mostly for the SEED spectrograms.
    positionLeft = 750;
    positionBottom = 25;
    positionWidth = 1850;
    positionHeight = 750;
    axesLeft = 0.13;
    axesBottom = 0.06;
    axesWidth = 0.995;
    axesHeight = 0.890;
    fontWeight = 'bold';
    fontSize = 18;

    %Now put these values into the info structure.
    info.positionLeft = positionLeft;
    info.positionBottom = positionBottom;
    info.positionWidth = positionWidth;
    info.positionHeight = positionHeight;
    info.axesLeft = axesLeft;
    info.axesBottom = axesBottom;
    info.axesWidth = axesWidth;
    info.axesHeight = axesHeight;
    info.fontWeight = fontWeight;
    info.fontSize = fontSize;

end  %End of if statement - if strcmp(instrument, 'SEED') :

if strcmp(instrument, 'EPEE') 

    addRequired(p, 'startDayOfYear', validScalarPosInteger);
    addRequired(p, 'startYear', validScalarPosInteger);
    addRequired(p, 'startHour', validScalarPosInteger);
    addRequired(p, 'startMinute', validScalarPosInteger);
    addRequired(p, 'startSecond', validScalarPosNum);

    addRequired(p, 'endDayOfYear', validScalarPosInteger);
    addRequired(p, 'endYear', validScalarPosInteger);
    addRequired(p, 'endHour', validScalarPosInteger);
    addRequired(p, 'endMinute', validScalarPosInteger);
    addRequired(p, 'endSecond', validScalarPosNum);

    addRequired(p, 'numTimeBinsToSum', validScalarPosInteger);
    addRequired(p, 'numTimeStepsToSkip', validScalarPosInteger);
    addRequired(p, 'CDFDataVersionNumber', validScalarPosNum);

    addRequired(p, 'peakEnergyLimit', validScalarPosInteger);
    addRequired(p, 'upperEnergyValue', validScalarPosInteger);
    addRequired(p, 'lowerEnergyValue', validScalarPosInteger);

    %Now parse the input arguments.
    parse(p, instrument, varargin{:});

    info = getDateTimeInformation(info, p);

    %Let us also generate a list of days of year and years for the entire
    %mission.  This is useful for programs that loop through the entire
    %data set.
    days2023 = 80 : 365;
    days2024 = [1 : 85 87 : 112];
    year2023 = 2023*ones(1, length(days2023));
    year2024 = 2024*ones(1, length(days2024));
    days = [days2023 days2024];
    years = [year2023 year2024];
    
    info.missionDays = days;
    info.missionYears = years;

    numTimeBinsToSum = p.Results.numTimeBinsToSum;
    numTimeStepsToSkip = p.Results.numTimeStepsToSkip;
    CDFDataVersionNumber = p.Results.CDFDataVersionNumber;

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%  Directory Information  %%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    EPEERootDir = '/SS1/STP-H9/';
    info.EPEERootDir = EPEERootDir;
    info.EPEEPlotDir = [EPEERootDir, 'Plots/'];
    info.EPEEDataDir = [EPEERootDir, 'EPEE/']; 
   
    %Convert to sweep voltage to ion energy.  This may not be correct but I
    %will start with this.
    EPEEDataSize = 65535; %2^16 - 1;
    info.EPEEDataSize = EPEEDataSize;

    %The instrument reference voltage.
    referenceVoltage = 3.0;
    info.referenceVoltage = referenceVoltage;

    %The instrument geometric factor as calculated by Gabe Wilson reported
    %to me in an email.  Geometric Factor (single ESA channel) = 6.4 +/-
    %0.3 x 10^-7 1/(sr * cm^2) 
    geometricFactor = 6.4e-7;  %Units are 1/(sr cm^2);

    %We convert the geometric factor into units of m^2 sr.
    geometricFactor = geometricFactor/1.0e4;
    numOpenings = 3780;
    totalGeometricFactor = numOpenings*geometricFactor;
    info.totalGeometricFactor = totalGeometricFactor;

    %The instrument plate factor. Plate Factor = 6.54 +/- 0.04
    plateFactor = 6.54;
    info.plateFactor = plateFactor;

    %The instrument through put.  Through_put = 0.060 +/- 0.001
    throughPut = 0.060;
    info.throughPut = throughPut;

    %The instrument Azimuth angle of acceptance. Azimuth Angle Acceptance 
    %= (-21.8 +/- 0.3, 21.8 +/- 0.2) degrees.
    azimuthAngleOfAcceptance = 21.8;  %Units are in degrees.
    info.azimuthAngleOfAcceptance = azimuthAngleOfAcceptance;

    %The instrument elevation angle of acceptance. = Elevation angle of 
    %Acceptance = (-4.96 +/- 0.06, 4.6 +/- 0.2) degrees
    elevationAngleOfAcceptance = 4.96; %Units are in degrees.
    info.elevationAngleOfAcceptance = elevationAngleOfAcceptance;

    %The ratio of the energy width over the energy.  dE/E = 0.0924 +/- 0.06
    deltaEOverE = 0.0924;  %No units
    info.deltaEOverE = deltaEOverE;

    %Instrument information.
    numEnergyBins = 100;
    numDosimeterADCBins = 16384;

    info.numEnergyBins = numEnergyBins;
    info.numDosimeterADCBins = numDosimeterADCBins;
    
    %We need a value for the ram velocity.  This is the speed at which the
    %space craft moves through space.  It is my understanding that this
    %value is 7.692 km/s = 7692 m/s.  I will use this as a rough estimate.
    ramVelocity = 7692;  %Units are m/s.
    info.ramVelocity = ramVelocity;

    %Let us also calculate the kinetic energy of O+ ions.  
    KEOPlus = 0.5*info.oxygenMass*(ramVelocity)^2; %Units are Joules.
    KEOPluseV = KEOPlus/info.electronVoltToJoule;  %Units are eV.
    info.KEOPlus = KEOPlus;
    info.KEOPluseV = KEOPluseV;

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%  Voltage Information %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %The voltage gain on the plate.
    plateVoltageGain = 0.1;
    info.plateVoltageGain = plateVoltageGain;

    %This is the value for converting plate voltage to energy of incoming
    %ions. This may not be correct!  The units are eV/Volt.  The citation
    %for the plate factor is : "A laminated energetic electrostatic
    %analyzer for 0–5 keV charged particles".  The exact value is 6.21+-
    %0.39.  I have a different value from Gabe's work.  Lets use that
    %instead of the paper since the citation is from a different instrument.
    plateVoltageToIonEnergy = plateFactor;

    %Finally we combine all of the above conversion factors.
    ADCVoltageCountsToIonEnergy = referenceVoltage*plateVoltageToIonEnergy/...
        (plateVoltageGain*EPEEDataSize);

    info.ADCVoltageCountsToIonEnergy = ADCVoltageCountsToIonEnergy;

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%  Current Information %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %Convert the adc values into a current.
    TIAGain = 5.0e7;
    info.TIAGain = TIAGain;

    %Lets convert to nanoAmperes.
    conversionToNanoAmps = 1.0e-9;
    
    %Units are in nanoAmps.
    ADCIonCountsToCurrent = ...
        referenceVoltage/(conversionToNanoAmps*EPEEDataSize*TIAGain);
    info.ADCIonCountsToCurrent = ADCIonCountsToCurrent;

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%% Energy Information %%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    info.peakEnergyLimit = p.Results.peakEnergyLimit;
    info.upperEnergyValue = p.Results.upperEnergyValue;
    info.lowerEnergyValue = p.Results.lowerEnergyValue;

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%% Physical Constants %%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    BoltzmannConstant = 1.381e-23; %Units are J/K
    info.BoltzmannConstant = BoltzmannConstant;




end  %End of if statement - if strcmp(instrument, 'EPEE') : 
    
%Now handle the instrument specific information cases.
if strcmp(instrument, 'HET')

    addRequired(p, 'startDayOfYear', validScalarPosInteger);
    addRequired(p, 'startYear', validScalarPosInteger);
    addRequired(p, 'startHour', validScalarPosInteger);
    addRequired(p, 'startMinute', validScalarPosInteger);
    addRequired(p, 'startSecond', validScalarPosNum);
    addRequired(p, 'endDayOfYear', validScalarPosInteger);
    addRequired(p, 'endYear', validScalarPosInteger);
    addRequired(p, 'endHour', validScalarPosInteger);
    addRequired(p, 'endMinute', validScalarPosInteger);
    addRequired(p, 'endSecond', validScalarPosNum);
    addRequired(p, 'anodeDeltaT', validScalarPosNum);
    addRequired(p, 'EBSDeltaT', validScalarPosNum);
    addRequired(p, 'phantomDeltaT', validScalarPosNum);
    addRequired(p, 'ESADeltaT', validScalarPosNum);

    %Now parse the input arguments.
    parse(p, instrument, varargin{:});

    info = getDateTimeInformation(info, p);

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%  Directory Information  %%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    HETRootDir = '/SS0/HallThruster/';
    info.HETRootDir = HETRootDir;
    info.HETPlotDir = [HETRootDir, 'Plots/'];
    info.HETAnodeDataDir = [HETRootDir, 'Data/Anode/'];
    info.HETESADataDir = [HETRootDir, 'Data/ESA/'];
    info.HETPhantomDataDir = [HETRootDir, 'Data/Phantom/'];
    info.HETEBSDataDir = [HETRootDir, '/Data/EBS/'];

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%  Instrument Information %%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    anodeCurrentToVoltageConversion = 1.0;
    info.anodeCurrentToVoltageConversion = anodeCurrentToVoltageConversion;

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%  Time Information %%%%%%%%%%%%%%%%%%%%%%%%%%

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    %Fill the info structure with the instrument delta T values.  These may
    %change so we put the actual values at the beginning of the program and
    %then put them into the info structure.
    anodeDeltaT = p.Results.anodeDeltaT;
    EBSDeltaT = p.Results.EBSDeltaT;
    phantomDeltaT = p.Results.phantomDeltaT;
    ESADeltaT = p.Results.ESADeltaT;

    %Fill the info structure.
    info.anodeDeltaT = anodeDeltaT;
    info.EBSDeltaT = EBSDeltaT;
    info.phantomDeltaT = phantomDeltaT;
    info.ESADeltaT = ESADeltaT;
    
end  %End of if statement - if strcmp(instrument, 'HET') :

end  %End of the function generateInformationStructure.m