# CN-WIHD v6.2: Scale, Spatiotemporal Dynamics and Impacts of China's Wildlife Exploitation for Precision Conservation

Open data, reproducible verification code and interactive portal for the *Nature Sustainability* manuscript **"Scale, spatiotemporal dynamics and impacts of China's wildlife exploitation for precision conservation"** by Chenchen Ding (Peking University / IIASA).

Live portal: https://dingchenchen6.github.io/cn-wihd-portal/

## Core Empirical Findings

1. **Multi-stream scale, metric divergence and spatiotemporal concentration**: Across 3,012 native terrestrial vertebrates, 610 species appear directly in 2014-2020 hunting verdicts and published trait models flag 750 more across 2,319 modelled taxa. Across 336 prefectures, 9,126 verdicts recorded 3,152,339 reported individuals (birds 64.8%, amphibians 30.9%; Gini = 0.889; top 30 prefectures = 80.9%). Crucially, verdict-count and individual-count top-30 lists share only 8 cities (19.9% vs 80.9% individual coverage), while equal-class weighting swaps 10 cities to raise mammal coverage from 32.5% to 76.4%. Across 510 deduplicated smuggling cases (2010-2020), 424 valued cases totalled RMB 2.678 billion, with 37 mega-cases (>=RMB 10M) holding 89.9% of value and 2018-2020 accounting for 73.2%.
2. **Ecological impacts across three levels**: Non-circular utilization interacts with body mass (P = 0.0007; binary VU/EN/CR interaction P = 0.0023) and taxonomic class (Use x Class LRT chi-sq = 19.38, df = 3, P = 0.00023) to raise China Red List risk, masking zero pooled cross-class direct effects (-0.0004, P = 0.985), while rarity suppresses local mammal court capture (beta = -0.702; four-class phylopath n = 1,886). Clean standardized camera-trap contrasts across 37 strict VU/EN/CR threatened vs 16 LC/NT non-threatened large mammals (n = 1,991) show steep local 5-km footprint depletion in threatened species (beta = -0.717, P = 0.0040; direct joint interaction -0.70, 95% CI -1.27 to -0.13, P = 0.016) decoupled from verdicts (P = 0.92). Extending Canos-Burguete et al. (2026, *Ecography*) across 3,100 modern China GBIF human observations shows 1,186 strictly non-native sightings across 25 exotic species (47.4% of freshwater turtle sightings; 5.8% excluding *Trachemys scripta*; 76.0% in China CITES; 100.0% missing origin metadata).
3. **Post-2020 contractions and four residual governance gaps**: Post-2020 archives show 80.0% lower fur harvests (50.45M to 10.09M pelts), sparse overt game-meat venues (14 zero-venue capitals; 97.9:1 catering snapshot ratio), 620 key-protected terrestrial species and 19.2% Wikipedia readership cooling in food-and-medicine mammals (P = 0.0007; 2018 placebo P = 0.83). Residual gaps include 66.1% unprotected hunted species (95 triple blind spots), reptile cafes in 30 capitals, a -33.3 pp coded-slang moderation drop on Taobao/Xiaohongshu and a 20-fold collapse in mega-smuggling fine+forfeiture ratios (45.5% to 2.2%; elasticity 0.588).
4. **Four-dimensional precision conservation blueprint and calibration benchmarks**: Standardized 4-axis zoning partitions all 31 provinces into five operational archetypes (7 port/border provinces capture 91.3% of located smuggling value; 8 flyway provinces capture 71.2% of reported poached individuals; 7 habitat-core provinces anchor 5-km reserve buffers), paired with a four-tier species watchlist, a 12-month patrol calendar and calibration benchmarks (2.95x watchlist accounting coverage, clean 37-species 2.05x [1.26-3.34] spatial buffer contrast, 2.58x-17.16x statutory sanction scaling).

## Repository Contents

- `docs/index.html` & `docs/assets/`: Interactive portal and 9 publication figures (6 v6.2 Main Figures + 3 Extended Data Figures).
- `data/`: 54 aggregated, anonymized FAIR CSV tables (`V62_T01..T05`, `V50_T01..T07`, `V45_T01..T04`, `V42_T01..T07`, `V4_T01..T07` and spatial summaries). Raw point coordinates and personal identifiers are excluded.
- `code/reproduce_key_metrics.R`: Independent verification script reproducing headline metrics directly from `data/`.

## Verification

```bash
Rscript code/reproduce_key_metrics.R
```

## License

MIT License (code) and CC-BY 4.0 (aggregated public tables). Contact: Chenchen Ding (`chenchen.ding@pku.edu.cn`, ORCID `0000-0001-6706-7996`).
