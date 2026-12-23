function [R, sinr, Prx] = noma_uplink_rates(g2, P, N, W)
%NOMA_UPLINK_RATES  Uplink NOMA with SIC at the BS: SINR and rate of every UE.
%   Implements eqs. (12), (13) and (15) of the page.
%
%   g2 : 1-by-K channel power gains |g_k|^2, g2(1) >= ... >= g2(K)
%        (UE1 = nearest ... UEK = farthest)
%   P  : transmit power of the UEs [W] (scalar, or 1-by-K)
%   N  : noise power N = N0*W [W]
%   W  : bandwidth [Hz]
%
%   The BS decodes UE1 first (strongest received signal), removes it, then
%   UE2, ... and UEK last. So UE_k only sees the signals of the UEs that are
%   decoded AFTER it (i > k) as interference:
%       SINR_k = P g_k^2 / (N + sum_{i>k} P g_i^2)      (12), (13)
%       R_k    = W log2(1 + SINR_k)                      (15)
%   NOTE: eq. (14) of the page is printed with an extra "1 +" in front of the
%   fraction; that "1 +" belongs inside the log2 of eq. (15), so SINR_k
%   here is the fraction alone (consistent with eqs. 12 and 13).
Prx  = P .* g2;                              % received power of each UE at the BS
tail = fliplr(cumsum(fliplr(Prx))) - Prx;    % sum_{i>k} P g_i^2
sinr = Prx ./ (N + tail);
R    = W * log2(1 + sinr);                   % bit/s
end
