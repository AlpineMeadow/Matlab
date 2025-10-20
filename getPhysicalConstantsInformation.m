function info = getPhysicalConstantsInformation(info)

%This function will add some physical constants to the information
%structure.  It is called by generateInformationStructure.m

%Set up some physical constant values.
speedOfLight = 299792458;               %Units of meters/second.

%Various masses.
atomicMassUnit = 1.6605402e-27;         %Units of kilograms.
massOfElectron = 9.1093837139e-31;      %Units of kilograms.
protonMass = 1.0080*atomicMassUnit;     %Units of kilograms.
oxygenMass = 15.999*atomicMassUnit;     %Units of kilograms.

%Energy Conversions.
electronVoltToJoule = 1.602176565e-19;  %1 eV -> 1 Joule.
kiloElectronVoltToJoule = 1.602176565e-16;  %1 keV -> 1 Joule.

%Energy to Kelvins.
BoltzmannsConstant = 1.380649e-23;      %Joules/K.

%Electric charge.
electronCharge = 1.602176634e-19;       %Units of Coulombs.
ionNumberPerAmpere = 6.241509074e18;    %Units of charge/second.

%Now fill the information structure.
info.speedOfLight = speedOfLight;

info.atomicMassUnit = atomicMassUnit;
info.electronMass = massOfElectron;
info.protonMass = protonMass;
info.oxygenMass = oxygenMass;    

info.electronVoltToJoule = electronVoltToJoule;
info.kiloElectronVoltToJoule = kiloElectronVoltToJoule;

info.BoltzmannsConstant = BoltzmannsConstant;

info.electronCharge = electronCharge;
info.ionNumberPerAmpere = ionNumberPerAmpere;

end  %End of the function getPhysicalConstantsInformation.m