function g2 = channel_gains(d_m)
%CHANNEL_GAINS  Power gain |g_k|^2 of the BS -> UE_k link (path loss only).
%   g2 = channel_gains(d_m) with d_m = distances in metres (vector).
%   Model: 3GPP urban macro, PL(dB) = 128.1 + 37.6*log10(d_km).
%   Returns a ROW vector, UE1 = closest ... UEK = farthest, as on the page.
PL_dB = 128.1 + 37.6*log10(d_m(:).'/1000);
g2    = 10.^(-PL_dB/10);
end
