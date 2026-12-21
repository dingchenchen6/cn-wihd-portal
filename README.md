# CN-WIHD v4.2: Confounder-Audited Data and Portal for China's Wildlife Hunting and Trade Governance

Interactive research portal: https://dingchenchen6.github.io/cn-wihd-portal/

## Overview

This repository archives the aggregated data tables, publication figures, verification code, and interactive portal for version 4.2 of the China Wildlife Illegal Hunting and Trade Database (CN-WIHD v4.2). The synthesis evaluates four linked governance mismatches across China's terrestrial vertebrate fauna:

1. **Species coverage, utilization synergy, and phylogenetic paths**: Four-class reconciliation of China's official 2021 List of State Key Protected Wild Animals (620 verified protected terrestrial species across 3,012 native terrestrial vertebrates after separating 59 marine taxa) and complete CITES trade matching (238 terrestrial species), paired with a uniform 3,071-species Wikipedia census (625,289 monthly rows, 2015-07 to 2025-12), non-circular body-mass-by-utilization synergy models (P = 0.0007), cross-class piecewise SEM (Fisher's C = 2.43, P = 0.296), and four-class phylogenetic path analyses (n = 1,886; all global C-test P > 0.17).
2. **Spatial calibration and camera-trap scale decoupling**: 31-fold leave-one-province-out spatial validation across 336 prefectures (9,126 verdicts; VIF 1.7-7.0) and standardized camera-trap abundance models across 158 surveys (2,105 rows, 55 large mammals >= 5 kg). Across 38 China Red List threatened large mammals (n = 923), local 5-km human footprint strongly depresses abundance (beta = -0.715, P = 0.0041), whereas prefectural verdict density is uninformative (beta = +0.031, P = 0.925).
3. **Market restructuring, population-adjusted demand, and coded moderation**: 16-year authorized Baidu seasonality (19/25 Holm-significant keywords), 31-province partial correlations controlling for total population, area, GBIF effort, and GDP (isolating cross-border smuggling coupling at r = +0.503, P_Holm = 0.030 while Taobao collapses to r = -0.003), CLIA fur statistics (-80.0%), filtered Dianping (97.9:1 shift) and geocoded AMap (691 venues, reptile cafes in 30/31 capitals) ledgers, unit-separated CITES and US LEMIS records, and a 24-parent equal-weighted moderation experiment (-33.3 pp on Taobao and Xiaohongshu).
4. **Hardened cross-border sentencing and utilization-specific bilingual attention**: Deduplicated ln-ln quantile regressions across 510 cross-border cases (2,000 province clusters; dual solvers agree within 2.41e-10) incorporating legal covariates, life-sentence right-censoring, and combined fine-plus-forfeiture sanctions (median 0.588; imprisonment q90-q50 contrast -0.101 to -0.154), paired with utilization-stratified bilingual Wikipedia models across 1,561 species (food-and-medicine mammals -19.2%, P = 0.00069; 2018 placebo P = 0.83).

## Repository Structure

- `docs/`: Static interactive portal (`index.html`) and 450 dpi PNG figures (`assets/Fig1_v42...png`, `assets/ED_Fig1_v42...png`).
- `data/`: Aggregated v4.2 (`V42_*`) and baseline (`V4_*`) CSV tables and summary JSON (`V42_SUMMARY_KEY_METRICS.json`).
- `code/`: Verification script (`reproduce_key_metrics.R`).
- `LICENSE`: MIT license for portal code and aggregated summary tables.

## Primary Data Provenance

Primary datasets originate from Liang et al. (2023, *Nature*, Figshare `10.6084/m9.figshare.22114913.v1`), Song et al. (2023, *Ecology*, `10.1002/ecy.4046`), the official 2021 NFGA/MARA List of State Key Protected Wild Animals, the CITES Trade Database, US FWS LEMIS, GBIF, IUCN Red List, China Biodiversity Red List 2020, CLIA, and the Wikimedia Pageviews API. Domestic platform outputs are released strictly as anonymized aggregated metrics.

## Contact

Chenchen Ding (ORCID: 0000-0001-6706-7996)
