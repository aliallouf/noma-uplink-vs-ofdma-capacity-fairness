function p = uplink_params()
%UPLINK_PARAMS  Common system parameters of the uplink case studies.
%   W   : bandwidth [Hz]
%   N0  : noise density [W/Hz]  (-174 dBm/Hz)
%   N   : total noise power at the BS, N = N0*W [W]   (eq. 12)
%   P   : transmit power of EACH UE [W]               (the "P" of eq. 12)
%         In the uplink every UE has its own power; the page uses the same P
%         for all UEs and relies on the distances to separate the received powers.
p.W     = 10e6;
p.N0    = 10^((-174 - 30)/10);
p.N     = p.N0 * p.W;
p.P_dBm = 23;                          % typical maximum UE power
p.P     = 10^((p.P_dBm - 30)/10);
end
