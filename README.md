# CN-WIHD v6.3: Scale, Spatiotemporal Dynamics and Impacts of China's Wildlife Exploitation for Precision Conservation

Open data, reproducible verification code and interactive portal for the *Nature Sustainability* manuscript **"Scale, spatiotemporal dynamics and impacts of China's wildlife exploitation for precision conservation"** by Chenchen Ding (Peking University / IIASA).

Live portal: https://dingchenchen6.github.io/cn-wihd-portal/

## Core Empirical Findings

1. **Multi-stream scale, metric driver reversal and telecoupled smuggling**: Across 3,012 native terrestrial vertebrates, 610 species appear in 2014-2020 hunting verdicts and trait models flag 750 more across 2,319 modelled taxa. Across 336 prefectures, 9,126 verdicts recorded 3,152,339 reported individuals (birds 64.8%, amphibians 30.9%; Gini = 0.889; top 30 prefectures = 80.9%), with 79.1% targeting non-key-protected fauna under China's secondary 'San-You' statute. Verdict-count and individual-count top-30 lists share only 8 cities because their landscape drivers reverse: verdicts track forested prefectures (forest beta = +0.244, P = 0.0047), whereas reported individuals track artificial farmland (+1.019, P = 0.0018) and lower GDP (-0.433, P = 0.0060). Across 510 deduplicated smuggling cases (2010-2020), 424 valued cases totalled RMB 2.678 billion (37 mega-cases = 89.9%); 89.6% of value (RMB 2.400B, 322 cases) involved exclusively foreign or non-terrestrial species, and the 73.2% adjudication peak during 2018-2020 reflects a 2.0-year mega-case adjudication lag (21.0% committed in 2018-2020).
2. **Ecological impacts with coding, edge-pressure and rarefaction audits**: Non-circular utilization interacts with body mass (P = 0.0007) and class (Use x Class LRT P = 0.00023) to raise China Red List risk. Single-class models confirm positive slopes in mammals (+0.635, P < 1e-10) and reptiles (+0.248), whereas the pooled amphibian artefact vanishes in single-class regressions (-0.075, P = 0.54) once 42.9% narrow-range endemism and 27 unflagged IUCN-hunted threatened amphibians are audited. Standardized camera contrasts across 37 strict VU/EN/CR threatened vs 16 LC/NT non-threatened large mammals (n = 1,991) show steep 5-km compound edge-pressure declines (-0.717, P = 0.0040; group difference -0.70, P = 0.016), persisting independently (-0.580, P = 0.043) after controlling foot x body mass (-0.293, P = 0.035) and remaining decoupled from court verdicts (P = 0.92) and individual density (P = 0.22). Across 3,100 modern China GBIF observations, 1,186 non-native records span 25 species (47.4% of freshwater turtles; 5.8% excluding *Trachemys scripta*; 100% missing pathway metadata); during 2020-2025, established *T. scripta* (54.6%) and aquaculture-introduced *Lithobates catesbeianus* (25.8%) formed 80.4%, while rarefied richness (m = 50) stayed flat at 4.0-4.8 species during 2019-2025.
3. **Pre-trend-audited market shifts and decomposed enforcement gaps**: Post-2020 archives show 80.0% lower fur harvests (50.45M to 10.09M pelts), sparse platform-filtered game-meat storefronts (14 zero capitals) and sharp 2022-2025 vs 2018-2019 search declines for bamboo rat (-71.3%), mist nets (-56.7%), hwamei (-55.7%), pangolin scales (-49.3%), ivory (-43.0%) and bear bile (-8.6%, correcting a pre-2020 trend artefact), alongside surges in thermal imagers (+101.7%), corn snakes (+48.8%) and geckos (+35.7%). Decomposing the 126-month bilingual Wikipedia panel shows the -19.2% food-and-medicine mammal divergence stemmed from a global English surge (+28.6%, P = 2.7e-7; +28.1% excluding COVID-19 spillover-media taxa) while Chinese views stayed flat (+3.9%, P = 0.49). Residual gaps include 66.1% non-key-protected hunted species (95 triple blind spots), reptile cafes in 30 capitals, a -33.3 pp slang moderation drop on Taobao/Xiaohongshu and mega-smuggling cash ratios of 2.2% (elasticity 0.588) paired with full contraband confiscation and 102-month median imprisonment.
4. **Four-dimensional precision conservation blueprint**: Standardized 4-axis zoning partitions all 31 provinces into five operational zones (7 port/border provinces capture 91.3% of located smuggling value; 8 flyway provinces capture 71.2% of reported poached individuals; 7 habitat-core provinces anchor 5-km reserve buffers), paired with a four-tier species watchlist, a 12-month patrol calendar and calibration benchmarks (2.95x watchlist coverage, 2.05x [1.26-3.34] 5-km buffer contrast, 2.58x-17.16x statutory sanction scaling).

## Repository Contents

- `docs/index.html` & `docs/assets/`: Interactive portal and 9 publication figures (6 v6.3 Main Figures + 3 Extended Data Figures).
- `data/`: 61 aggregated, anonymized FAIR CSV tables (`V63_T01..T07`, `V62_T01..T05`, `V50_T01..T07`, `V45_T01..T04`, `V42_T01..T07`, `V4_T01..T07` and spatial summaries). Raw point coordinates and personal identifiers are excluded.
- `code/reproduce_key_metrics.R`: Independent verification script reproducing headline metrics directly from `data/`.

## Verification

```bash
Rscript code/reproduce_key_metrics.R
```

## License

MIT License (code) and CC-BY 4.0 (aggregated public tables). Contact: Chenchen Ding (`chenchen.ding@pku.edu.cn`, ORCID `0000-0001-6706-7996`).
