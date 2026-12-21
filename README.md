# CN-WIHD v4.5: Scarcity Traps and Adaptive Displacement in China's Wildlife Governance

Interactive research portal: https://dingchenchen6.github.io/cn-wihd-portal/

## Overview

This repository archives the aggregated data tables, publication figures, verification code, and interactive portal for version 4.3 of the China Wildlife Illegal Hunting and Trade Database (CN-WIHD v4.5). The synthesis evaluates four structural asymmetries across China's terrestrial vertebrate fauna under strict post-2020 wildlife prohibitions:

1. **The scarcity trap in reactive protection**: Four-class reconciliation of China's official 2021 List of State Key Protected Wild Animals (620 protected terrestrial species across 3,012 native terrestrial vertebrates) and complete CITES trade matching (242 terrestrial species), paired with non-circular body-mass-by-utilization synergy models (P = 0.0007), cross-class piecewise SEM (Fisher's C = 2.43, P = 0.296), and four-class phylogenetic path analyses (n = 1,886; all global C-test P = 0.17-0.71).
2. **Spatial decoupling between courtrooms and threatened mammals**: 336 prefectural verdicts (9,126 cases; 79.1% non-key-protected Type 1 offences) contrasted against 158 standardized camera-trap surveys (2,105 rows, 55 large mammals >= 5 kg). Across 42 China Red List threatened large mammals (151 surveys, n = 923), local 5-km human footprint strongly depresses abundance (beta = -0.715, P = 0.0041), whereas prefectural verdict density shows zero association (beta = +0.031, P = 0.925).
3. **Selective contraction and adaptive market displacement**: 16-year authorized Baidu seasonality (19/25 Holm-significant keywords), 31-province four-factor population-adjusted partial correlations (isolating cross-border smuggling coupling at r = +0.503, P_Holm = 0.030 while Taobao drops to r = -0.003), CLIA fur contraction (-80.0%), Dianping 97.9:1 shift, AMap 31-capital retail audits (reptile cafes in 30/31 capitals), and a 24-parent equal-weighted moderation experiment (-33.3 pp on Taobao and Xiaohongshu).
4. **Cross-border smuggling gateways, deterrence gap and selective public cooling**: Spatial gateway mapping of 509 georeferenced smuggling cases (121 hubs), deduplicated ln-ln quantile regressions (2,000 province clusters; br vs fnb max diff 2.41e-10) showing sub-proportional combined fine-plus-forfeiture sanctions (median 0.588) and upper-tail imprisonment flattening (-0.101 to -0.154), and 1,561-species bilingual Wikipedia panels isolating cooling in food-and-medicine mammals (-19.2%, P = 0.0007; 2018 placebo P = 0.83).

## Repository Structure

- `docs/`: Static interactive portal (`index.html`) and 450 dpi PNG figures (`assets/Fig1_v43...png`, `assets/ED_Fig1_v43...png`).
- `data/`: Aggregated CSV tables (`V43_*`, `V42_*`, `V4_*`) and summary JSON (`V42_SUMMARY_KEY_METRICS.json`).
- `code/`: Summary verification script (`reproduce_key_metrics.R`).
- `LICENSE`: MIT license for portal code and aggregated summary tables.

## Contact

Chenchen Ding (ORCID: 0000-0001-6706-7996)

## v4.5 Update: China GBIF 'Far-from-Home' Trade Signal Audit

- Added `Extended Data Fig. 5` (`docs/assets/ED_Fig5_v45_gbif_far_from_home_trade_signals.png`) and four aggregated tables (`data/V45_T01..T04_*.csv`) operationalizing Canos-Burguete et al. (2026, *Ecography*, `10.1002/ecog.08916`) across 3,100 modern China GBIF human observations.
- Documented 1,186 strictly non-native sightings across 25 exotic species (47.4% of non-marine turtle sightings, 76.0% in China's CITES database, 100.0% missing establishment-means metadata) and their effort-controlled coupling with urban demand, exotic e-commerce and 31-capital reptile cafes.
