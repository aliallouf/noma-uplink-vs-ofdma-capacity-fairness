%% UPLINK CASE 2 - NOMA vs OFDMA in the uplink: rates, sum capacity, fairness
% (eqs. 15, 16, 17)
%   2A  per-UE rates for K = 4 users, NOMA vs OFDMA
%   2B  sum capacity (eq. 17) and fairness for K = 2..8 users
%   2C  sum capacity versus the UE transmit power (K = 4)
clear; clc; close all;
p = uplink_params();

%% 2A - K = 4 users
d  = [100 250 500 1000];
K  = numel(d);
g2 = channel_gains(d);
Rn = noma_uplink_rates(g2, p.P, p.N, p.W) / 1e6;        % eq. (15), Mbit/s
Ro = ofdma_uplink_rates(g2, p.P, p.N0, p.W) / 1e6;      % eq. (16), Mbit/s
T = table((1:K).', d(:), Rn(:), Ro(:), ...
    'VariableNames', {'UE','Distance_m','NOMA_Mbps','OFDMA_Mbps'});
disp(T);
fprintf('Sum capacity (eq. 17): NOMA = %.1f, OFDMA = %.1f Mbit/s  (NOMA +%.0f %%)\n', ...
        sum(Rn), sum(Ro), 100*(sum(Rn)/sum(Ro) - 1));
fprintf('Fairness F:           NOMA = %.3f, OFDMA = %.3f\n\n', jain_index(Rn), jain_index(Ro));

%% 2B - Number of users K = 2..8 (UEs spread between 100 m and 1000 m)
Kvec = 2:8;
RT_n = zeros(size(Kvec));  F_n = RT_n;  RT_o = RT_n;  F_o = RT_n;
for i = 1:numel(Kvec)
    gk = channel_gains(linspace(100, 1000, Kvec(i)));
    rn = noma_uplink_rates(gk, p.P, p.N, p.W);
    ro = ofdma_uplink_rates(gk, p.P, p.N0, p.W);
    RT_n(i) = sum(rn)/1e6;  F_n(i) = jain_index(rn);
    RT_o(i) = sum(ro)/1e6;  F_o(i) = jain_index(ro);
end
T = table(Kvec(:), RT_n(:), RT_o(:), F_n(:), F_o(:), ...
    'VariableNames', {'K','RT_NOMA_Mbps','RT_OFDMA_Mbps','F_NOMA','F_OFDMA'});
disp(T);

%% 2C - Sum capacity versus UE transmit power (K = 4)
PdBm = -10:5:40;
RT_n_P = zeros(size(PdBm));  RT_o_P = RT_n_P;
for n = 1:numel(PdBm)
    P = 10^((PdBm(n) - 30)/10);
    RT_n_P(n) = sum(noma_uplink_rates(g2, P, p.N, p.W)) / 1e6;
    RT_o_P(n) = sum(ofdma_uplink_rates(g2, P, p.N0, p.W)) / 1e6;
end

%% Plots
figure('Name', 'Uplink case 2 - NOMA vs OFDMA', 'Position', [100 100 1100 700]);
subplot(2,2,1);
bar([Rn(:), Ro(:)]); grid on;
set(gca, 'XTickLabel', compose('UE%d', (1:K).'));
ylabel('Rate [Mbit/s]'); legend('NOMA', 'OFDMA', 'Location', 'northeast');
title(sprintf('Rate per UE, K = 4 (%s m)', strjoin(string(d), ' / ')));

subplot(2,2,2);
plot(Kvec, RT_n, 'b-o', Kvec, RT_o, 'r-s', 'LineWidth', 1.5); grid on;
xlabel('Number of users K'); ylabel('Sum capacity R_T [Mbit/s]');
legend('NOMA', 'OFDMA', 'Location', 'east'); title('Sum capacity, eq. (17)');

subplot(2,2,3);
plot(Kvec, F_n, 'b-o', Kvec, F_o, 'r-s', 'LineWidth', 1.5); grid on;
xlabel('Number of users K'); ylabel('Fairness index F');
legend('NOMA', 'OFDMA', 'Location', 'best'); title('Fairness');

subplot(2,2,4);
plot(PdBm, RT_n_P, 'b-o', PdBm, RT_o_P, 'r-s', 'LineWidth', 1.5); grid on;
xlabel('UE transmit power P [dBm]'); ylabel('Sum capacity R_T [Mbit/s]');
legend('NOMA', 'OFDMA', 'Location', 'northwest'); title('Sum capacity vs power, K = 4');
