# CN-WIHD v5.0: Scale, Spatiotemporal Dynamics and Impacts of China's Wildlife Exploitation for Precision Conservation

Open data, reproducible verification code and interactive portal for the *Nature Sustainability* manuscript **"Scale, spatiotemporal dynamics and impacts of China's wildlife exploitation for precision conservation"** by Chenchen Ding (Peking University / IIASA).

Live portal: https://dingchenchen6.github.io/cn-wihd-portal/

## Core Empirical Findings

1. **Multi-stream scale and extreme spatiotemporal concentration**: Across 3,012 native terrestrial vertebrates, 1,360 species (45.2%) face documented (610) or model-predicted (750) harvest. Across 336 prefectures (2014-2020), 9,126 verdicts recorded 3,152,339 seized individuals (birds 64.8%, amphibians 30.9%; Gini = 0.889; top 30 prefectures = 80.9%). Across 510 deduplicated smuggling cases (2010-2020), 424 valued cases totalled RMB 2.678 billion, with 37 mega-cases (>=RMB 10M) holding 89.9% of value and 2018-2020 accounting for 73.2%.
2. **Ecological impacts across three levels**: Non-circular utilization interacts with body mass to elevate China Red List threat (P = 0.0007), while rarity suppresses local mammal court capture (beta = -0.702; four-class phylopath n = 1,886). Standardized camera-trap surveys (151 sites, 38 threatened large mammals) show steep depletion along local 5-km human footprint (beta = -0.715, P = 0.0041; >67% drop) yet decoupling from prefectural verdicts (P = 0.925). Extending Canos-Burguete et al. (2026, *Ecography*) across 3,100 modern China GBIF human observations shows 1,186 strictly non-native sightings across 25 exotic species (47.4% of freshwater turtle sightings; 76.0% in China CITES; 100.0% missing origin metadata).
3. **Policy gains and four residual governance gaps**: China's 2020-2021 reforms cut fur harvests by 80.0% (50.45M to 10.09M pelts), cleared overt game-meat listings from 14 of 31 capitals (97.9:1 Dianping shift), expanded key protection to 620 terrestrial species and cooled Chinese Wikipedia readership for food-and-medicine mammals by 19.2% (P = 0.0007; 2018 placebo P = 0.83). Residual gaps include 66.1% unprotected hunted species (95 triple blind spots), reptile cafes in 30 capitals, a -33.3 pp coded-slang moderation drop on Taobao/Xiaohongshu and a 20-fold collapse in mega-smuggling fine+forfeiture ratios (45.5% to 2.2%; elasticity 0.588).
4. **Four-dimensional precision conservation blueprint**: Standardized 4-axis zoning partitions all 31 provinces into five operational archetypes (7 port/border provinces capture 91.3% of located smuggling value; 8 flyway provinces capture 71.2% of poached individuals; 7 habitat-core provinces anchor 5-km reserve buffers), paired with a four-tier species watchlist, a 12-month patrol calendar and model-based calibration benchmarks (2.95x watchlist coverage, 2.04x gradient abundance contrast, 2.58x-17.16x proportional sanctions).

## Repository Contents

- `docs/index.html` & `docs/assets/`: Interactive portal and 9 publication figures (4 v5.0 Main Figures + 5 Extended Data Figures).
- `data/`: 49 aggregated, anonymized FAIR CSV tables (`V50_T01..T07`, `V45_T01..T04`, `V42_T01..T07`, `V4_T01..T07` and spatial summaries). Raw point coordinates and personal identifiers are excluded.
- `code/reproduce_key_metrics.R`: Independent verification script reproducing headline metrics directly from `data/`.

## Verification

```bash
Rscript code/reproduce_key_metrics.R
```

## License

MIT License (code) and CC-BY 4.0 (aggregated public tables). Contact: Chenchen Ding (`chenchen.ding@pku.edu.cn`, ORCID `0000-0001-6706-7996`).
