# CN-WIHD v3.5: China Wildlife Illegal Hunting, Trade and Governance Research Portal

Interactive web portal, aggregated statistical tables, and verification scripts for the China Wildlife Illegal Hunting and Trade Database (CN-WIHD v3.5; 1981-2026).

**Interactive Web Portal (GitHub Pages):** https://dingchenchen6.github.io/cn-wihd-portal/

## Overview

CN-WIHD v3.5 integrates 28 empirical streams spanning 46 years (1981-2026) across 3,071 native Chinese terrestrial vertebrates (Mammalia, Aves, Reptilia, and Amphibia), including CITES trade records (1981-2024), domestic hunting prosecutions (336 prefectures, 9,126 verdicts, 3.15 million individuals), cross-border smuggling cases (927 records, 538 cases), nationwide camera-trap surveys (349 deployments, 154 reserve disturbance records), bilingual Wikipedia pageview panels (137 months, 315,324 species-months), six Chinese digital platforms (16-year Baidu Search Index across 60 keywords, 100 paired overt-versus-coded compliance audits, 952 item-level Taobao shipping records, and 553 dated Douyin clips), 691 geocoded physical retail storefronts across all 31 provincial capitals, 5.55 million 19-year GBIF China citizen-science observations, NGO patrol and litigation archives (2008-2026), Wayback policy captures, 59 OpenAlex bibliographic records, and 973 monthly Wikimedia platform exposure baselines.

## Repository Structure

```text
.
├── docs/                                # Static GitHub Pages interactive research portal
│   ├── index.html                       # Self-contained portal with inline GS(2024)0650 GeoJSON
│   ├── .nojekyll
│   └── assets/
│       ├── cn_prov_gs2024.geojson       # Simplified China provincial boundaries (GS(2024)0650)
│       ├── cn_lines_gs2024.geojson      # Standard national boundary and ten-dash line
│       └── figures/                     # Web-optimized PNGs of Main Figs. 1-4 and ED Figs. 1-8
├── data/                                # Aggregated summary tables (V3_T01 to V3_T36)
│   ├── V3_T01_*.csv ... V3_T36_*.csv    # Model outputs, valuation bounds, and bias diagnostics
│   └── database_inventory.csv           # Row-count inventory of 53 SQLite tables and 9 views
├── code/
│   └── reproduce_key_metrics.R          # Base R verification script for headline summary metrics
├── LICENSE
└── README.md
```

## Reproducing Summary Checks

Requires R (>= 4.2; base R only for `code/reproduce_key_metrics.R`). Run from the repository root:

```bash
Rscript code/reproduce_key_metrics.R
```

## Notes on Evidence Tiers and Data Availability

- Official statistical audits, directly observed enforcement or survey floors, and detection-adjusted scenario estimates ($p_d \in \{20\%, 10\%, 5\%\}$) are separated throughout the portal and summary tables.
- Full manuscript drafts and raw third-party archives are kept outside this public portal repository during peer review; complete replication code and underlying database build pipelines will be archived upon publication.

## Contact

Chenchen Ding, Ph.D.  
Institute of Ecology, Peking University & International Institute for Applied Systems Analysis (IIASA)  
ORCID: https://orcid.org/0000-0001-6706-7996 | Email: chenchen.ding@pku.edu.cn

## License

Code in `code/` and portal assets in `docs/` are released under the MIT License (see `LICENSE`). Aggregated statistical tables in `data/` are provided under CC BY 4.0.
