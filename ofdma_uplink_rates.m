function R = ofdma_uplink_rates(g2, P, N0, W)
%OFDMA_UPLINK_RATES  Uplink OFDMA throughput per UE, eq. (16) of the page.
%   R_k = W_k log2(1 + P_k g_k^2 / N_k),   W_k = W/K,   N_k = N0*W_k
%   Bandwidth is shared equally. Each UE keeps its own transmit power
%   P_k = P, the same as in the NOMA uplink, so both schemes are compared
%   with the same per-UE power (the page only says that "bandwidth and
%   power are shared equally"; here the power of each UE is simply P).
K  = numel(g2);
Wk = W / K;
Nk = N0 * Wk;
R  = Wk * log2(1 + P .* g2 ./ Nk);           % 1-by-K, bit/s
end
