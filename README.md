# Uplink NOMA vs OFDMA: rates, sum capacity and fairness (MATLAB)

**Goal.** Compare uplink NOMA with uplink OFDMA using the formulas of section 2.2 "NOMA for uplink" of an IntechOpen chapter on NOMA for 5G (eqs. 15 to 17): per-user rates, sum capacity, fairness, and the effect of the number of users and of the transmit power.

## Background

**NOMA uplink** (eq. 15): all UEs use the whole band with the same power P; the BS decodes the nearest user first and removes it, so UE<sub>k</sub> only sees the users decoded after it (i > k):

$$R_k=W\log_2\!\left(1+\frac{P g_k^2}{N+\sum_{i>k}P g_i^2}\right),\qquad N=N_0W$$

**OFDMA uplink** (eq. 16): each UE gets an orthogonal share of the band, $W_k=W/K$ with noise $N_k=N_0W_k$:

$$R_k=W_k\log_2\!\left(1+\frac{P_k g_k^2}{N_k}\right)$$

The chapter says bandwidth and power are "shared equally". Here every UE keeps its own power $P_k=P$ in both schemes (uplink UEs have their own battery), so the comparison is made with the same per-UE power. With a narrower band the noise also drops, so each OFDMA user's SNR is K times its full-band SNR.

**Sum capacity** (eq. 17): $R_T=\sum_k R_k$. **Fairness**: Jain's index $F=(\sum R_k)^2/(K\sum R_k^2)$ with $1/K\le F\le1$ (the chapter does not define it in the pages used here, so Jain's index is an assumption).

## Scenario

| Parameter | Value |
|---|---|
| 2A | K = 4 UEs at 100 m, 250 m, 500 m, 1000 m |
| 2B | K = 2 to 8 UEs spread evenly from 100 m to 1000 m |
| 2C | K = 4 as in 2A, UE power from -10 to 40 dBm |
| UE transmit power | 23 dBm in 2A and 2B |
| Bandwidth, noise | 10 MHz, -174 dBm/Hz |
| Path loss | 128.1 + 37.6 log10(d in km) dB |

## Files

| File | Role |
|---|---|
| `uplink_case2_noma_vs_ofdma.m` | Main script (parts 2A, 2B, 2C and the four plots) |
| `noma_uplink_rates.m` | Uplink NOMA SINR and rates (eqs. 12, 13, 15) |
| `ofdma_uplink_rates.m` | Uplink OFDMA rates (eq. 16) |
| `jain_index.m` | Fairness index |
| `channel_gains.m`, `uplink_params.m` | Path-loss gains and shared parameters |
| `results/` | Figure and console output |

## How to run

```matlab
uplink_case2_noma_vs_ofdma
```

No toolbox is required.

## Results and how to read them

### Figure (`results/uplink_case2_figures.png`)

![Uplink case 2](results/uplink_case2_figures.png)

**Top left: rate per UE (K = 4).** For every UE the NOMA bar is higher than the OFDMA bar (49.0 vs 35.3, 36.5 vs 22.9, 27.9 vs 13.6 and 8.3 vs 5.1 Mbit/s). In NOMA each user uses the whole band; in OFDMA each gets a quarter of it. The sum capacity is 121.7 Mbit/s for NOMA against 76.9 Mbit/s for OFDMA, about **58% more**. The fairness index is 0.808 for NOMA and 0.746 for OFDMA for this layout.

**Top right: sum capacity vs number of users.** NOMA stays flat at about 121 to 122 Mbit/s whatever K. The NOMA sum capacity is exactly $W\log_2(1+\sum_k Pg_k^2/N)$, and it is dominated by the nearest user (100 m), so extra, farther users add almost nothing; they share the same capacity. OFDMA is much lower (66 to 72 Mbit/s) and not monotonic: it dips at K = 4 and then rises, because two effects compete when K grows. Each user's band shrinks (W/K), but its noise shrinks too while its power stays P, so each user's SNR is multiplied by K.

**Bottom left: fairness vs number of users.** In this sweep OFDMA is fairer than NOMA for every K (0.60 to 0.77 against 0.57 to 0.66), and both improve with K. In 2A, with a different layout (100, 250, 500, 1000 m), NOMA is the fairer one (0.808 vs 0.746). So fairness depends on how the users are placed, and NOMA does not win or lose on fairness in general. In NOMA the near user has a strong SINR and the last users are limited by noise and by the interference left, so the rates are spread widely.

**Bottom right: sum capacity vs UE transmit power (K = 4).** Both curves grow with the power, NOMA stays above OFDMA everywhere. The gap in Mbit/s widens (about 8 Mbit/s at -10 dBm to about 46 Mbit/s at 40 dBm) while the relative advantage falls from about +86% to about +35%.

### Console output (`results/console_output.txt`)

| K | R_T NOMA | R_T OFDMA | F NOMA | F OFDMA |
|---|---|---|---|---|
| 2 | 121.26 | 72.39 | 0.573 | 0.602 |
| 3 | 121.28 | 66.57 | 0.569 | 0.629 |
| 4 | 121.34 | 66.17 | 0.590 | 0.671 |
| 5 | 121.46 | 67.01 | 0.610 | 0.705 |
| 6 | 121.62 | 68.20 | 0.628 | 0.732 |
| 7 | 121.82 | 69.46 | 0.646 | 0.752 |
| 8 | 122.06 | 70.70 | 0.661 | 0.769 |

(Sum capacities in Mbit/s.) The power-sweep values quoted above (17.3 vs 9.3 at -10 dBm and 178.2 vs 132.3 at 40 dBm) were obtained with an independent Python check of the same formulas and match the curves in the figure.

## Assumptions and limits
- Perfect channel knowledge, path loss only, perfect SIC.
- The OFDMA bandwidth is split equally, as in the chapter. An OFDMA with unequal bandwidth shares can do better (a classic result is that sharing the band in proportion to the received powers reaches the multiple-access sum capacity), so part of NOMA's advantage here comes from the equal split.
- Jain's index is assumed for the fairness index.

## Reference
IntechOpen chapter on NOMA for 5G, section 2.2 "NOMA for uplink" (eqs. 15 to 17).
