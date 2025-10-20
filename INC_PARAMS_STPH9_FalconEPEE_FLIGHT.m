%% Top-level parameters
INSTRUMENT = 'EPEE';
HOST = 'STP-H9';
EPOCH = '6 Jan 1980 00:00:00';
LAUNCH = '1 Jan 2023 00:00:00';
TICKSPERSEC = 1;
SECS_PER_DAY = 86400;
NUM_MODES = 16;
EXTENSION = '.bin';

%% File info
FILE_EXTENSION = '*.*';
% FILE_EXTENSION = ''; % for no extension.

%% Types of packet
PACKET_TYPES = ["LRT"];
%PACKET_PARAMS = ["DATA_TIME","SWEEP_VOLTAGE","SWEEP_DATA","TEMPERATURE"];
PACKET_PARAMS = ["DATA_TIME","SWEEP_VOLTAGE","SWEEP_DATA"];
PACKET_PARAM_ATTRIBS = ["DSC","POS","LEN","BPD"];
PACKET_PARAM_DATA = ["NAME","DATA"];
    
%% CRC info
LEN_CRC = 2;
CRC_LEN = 2;
CRC_INIT = strcat('FFFF');

%% Packet sync patterns
% H&S packets

% TYPE1_PKT_SYNC = '99999999';
% TYPE1_PKT_FOOT = '98989898'; %No footer for GPIM LR packets.
% TYPE1_PKT_LEN = 512;
% TYPE1_PKT_ID = '64';
% TYPE1_PKT_IDLOC = 6;

%% SOH packets Type 1
% Packet parameters
% DATAx_PKT_SYNC = Sync pattern in hex, denoting the start of the
% instrument part of the packet
% _FOOT = Footer pattern in hex, which should only be followed by the instrument CRC.
% _LEN = length of packet including the instrument CRC.

% TYPE1_PKT_SYNC = '4D455341';
% TYPE1_PKT_FOOT = '4153454D';
% TYPE1_PKT_LEN = 512;
% TYPE1_PKT_ID = 64;
% TYPE1_PKT_IDLOC = 6;
% GROUND TYPE1_PKT_SYNC = '1ACFFC1D8183';
TYPE1_PKT_SYNC='1EBA';
TYPE1_PKT_FOOT = '4153454D'; 
TYPE1_PKT_LEN = 1256;
TYPE1_PKT_ID = '4C';
TYPE1_PKT_IDLOC = 49;
TYPE1_FILE_EXTENSION = '.out';

TYPE1_PKT_DATA_TIME_DSC = 'Time in seconds since epoch'; % checked
TYPE1_PKT_DATA_TIME_POS = 39;
TYPE1_PKT_DATA_TIME_LEN = 1;
TYPE1_PKT_DATA_TIME_BPD = 4;
TYPE1_PKT_DATA_TIME_LENDIAN = 1;

TYPE1_PKT_SWEEP_VOLTAGE_DSC = 'Instrument sweep voltage ADC counts'; % checked
TYPE1_PKT_SWEEP_VOLTAGE_POS = 459;
TYPE1_PKT_SWEEP_VOLTAGE_BPD = 2;
TYPE1_PKT_SWEEP_VOLTAGE_LEN = 100;
TYPE1_PKT_SWEEP_VOLTAGE_LENDIAN = 1;

TYPE1_PKT_SWEEP_DATA_DSC = 'Instrument anode ADC counts'; % checked
TYPE1_PKT_SWEEP_DATA_POS = 859;
TYPE1_PKT_SWEEP_DATA_BPD = 2;
TYPE1_PKT_SWEEP_DATA_LEN = 100;
TYPE1_PKT_SWEEP_DATA_LENDIAN = 1;

%TYPE1_PKT_TEMPERATURE_DSC = 'Temperature'; % checked
%TYPE1_PKT_TEMPERATURE_POS = 20;
%TYPE1_PKT_TEMPERATURE_BPD = 1;
%TYPE1_PKT_TEMPERATURE_LEN = 1;
%TYPE1_PKT_TEMPERATURE_LENDIAN = 1;