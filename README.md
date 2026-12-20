# CN-WIHD v4.0: Audited Data and Portal for China's Wildlife Hunting and Trade Governance

Interactive research portal: https://dingchenchen6.github.io/cn-wihd-portal/

## Overview

This repository archives the audited aggregated tables, publication figures, and interactive web portal for version 4.0 of the China Wildlife Illegal Hunting and Trade Database (CN-WIHD v4.0). The synthesis integrates four reconciled data pillars:

1. **Species protection and digital visibility**: Four-class reconciliation of China's official 2021 List of State Key Protected Wild Animals against the GBIF Taxonomy Backbone (620 verified protected species across 3,012 strictly terrestrial native vertebrates after excluding 59 marine taxa) paired with a uniform 3,071-species Wikidata and Wikipedia census (625,289 monthly pageview rows across 2015-07 to 2025-12).
2. **Spatial calibration and camera-trap cross-validation**: 31-fold leave-one-province-out spatial validation across 336 prefectures (9,126 verdicts) and standardized camera-trap abundance models across 158 surveys (2,105 large-mammal rows, >=5 kg) with prefecture boundary-distance sensitivity and reserve disturbance records.
3. **Market restructuring and platform moderation**: 16-year authorized Baidu search seasonality (Holm-corrected across 25 keywords), 31-province partial correlations controlling for GBIF records and per-capita GDP, CLIA fur harvest statistics (2018-2023), filtered Dianping (12 cities) and geocoded AMap (31 provincial capitals, 691 venues) retail ledgers, unit-separated CITES and US LEMIS records, and a 24-parent equal-weighted overt-versus-coded moderation audit across four domestic platforms.
4. **Case-level cross-border sentencing**: Deduplicated ln-ln quantile regressions across 510 unique cross-border smuggling cases (single-row fine n = 264, imprisonment n = 285) with 2,000 province-cluster bootstrap resamples and dual-solver verification (`br` vs `fnb`).

## Repository Structure

- `docs/`: Static interactive portal (`index.html`) and 450 dpi PNG figures (`assets/Fig1..4.png`, `assets/ED_Fig1..4.png`).
- `data/`: Audited aggregated CSV tables (`V4_T01b` to `V4_T07c`) and summary metadata (`V4_SUMMARY_KEY_METRICS.json`).
- `code/`: Summary verification script (`reproduce_key_metrics.R`).
- `LICENSE`: MIT license for portal code and aggregated summary tables.

## Primary Data Provenance

Primary published datasets originate from Liang et al. (2023, *Nature*, Figshare `10.6084/m9.figshare.22114913.v1`), Song et al. (2023, *Ecology*, `10.1002/ecy.4046`), the official 2021 NFGA/MARA List of State Key Protected Wild Animals, the CITES Trade Database, US FWS LEMIS, GBIF, IUCN Red List, CLIA, and the Wikimedia Pageviews API. Domestic platform outputs are released strictly as anonymized aggregated metrics.

## Contact

Chenchen Ding (ORCID: 0000-0001-6706-7996)
