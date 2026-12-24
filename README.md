# CN-WIHD v6.4: Scale, Spatiotemporal Dynamics and Impacts of China's Wildlife Exploitation for Precision Conservation

Open data, reproducible verification code and interactive portal for the *Nature Sustainability* manuscript **"Scale, spatiotemporal dynamics and impacts of China's wildlife exploitation for precision conservation"** by Chenchen Ding (Peking University / IIASA).

Live portal: https://dingchenchen6.github.io/cn-wihd-portal/

## Core Empirical Findings

1. **Multi-stream species filtering, metric reversal and telecoupled smuggling**: Across 3,012 native terrestrial vertebrates, four exploitation streams jointly detect 1,115 species (37.0%), yet only 23 (2.1%) span all four (verdict-to-smuggling Jaccard = 0.043; 60.8% of hunted species missed elsewhere). Multivariable filtering models (n = 1,894) confirm opposing filters: domestic verdicts favour anthropogenic habitats (OR = 1.49, P = 0.0023) and lower threat (n = 2,302, OR = 0.62, P = 0.010), whereas CITES (OR = 17.16) and smuggling (OR = 8.59) filter strongly towards 2021 key-protected megafauna. Across 336 prefectures, 9,126 verdicts logged 3,152,339 individuals (top 30 = 80.9%; Gini = 0.889), with opposing spatial drivers for verdicts (forest +0.244) versus individuals (artificial farmland +1.019, GDP -0.433). Across 510 deduplicated smuggling cases (424 valued = RMB 2.678B), 89.6% involved foreign taxa and mega-cases (37 cases = 89.9% of value) carried a 2.0-year median adjudication lag.
2. **Ecological impacts with coding, edge-pressure and rarefaction audits**: Non-circular utilization compounds body mass (P = 0.0007) and varies by class (LRT P = 0.00023), with positive single-class risk slopes in mammals (+0.635) and reptiles (+0.248), whereas the pooled amphibian artefact vanishes (-0.075, P = 0.54) once narrow-range endemism (42.9% <20,000 km2) and 27 unflagged IUCN-hunted amphibians are audited. Camera contrasts across 37 strict threatened vs 16 tolerant large mammals (n = 1,991) show steep 5-km compound edge-pressure loss (-0.717; group difference -0.70, P = 0.016; persisting independently at -0.580, P = 0.043 after controlling body-mass sensitivity). Across 3,100 modern China GBIF observations, 1,186 non-native records span 25 species (47.4% of freshwater turtles, 5.8% excluding *Trachemys scripta*; 100% missing pathway metadata), with established *T. scripta* (54.6%) and aquaculture bullfrogs (25.8%) forming 80.4% in 2020-2025 alongside flat rarefied richness (m = 50: 4.0-4.8 species/year).
3. **Motivation-stratified demand shifts, digital evasion and deterrence**: Across all 59 non-zero-baseline 180-month Baidu keywords, 2022-2025 vs 2018-2019 shifts diverged strongly across five motivation-policy groups (Kruskal-Wallis H = 19.08, P = 0.00076; three use groups H = 11.87, P = 0.0026; legal-food baseline -19.0%). Statutory 2020-2021 targets (n = 16; median -36.2%; 15/16 declining, sole rise in aquatically exempted wood frog +10.9%) and legacy medicinal/luxury goods (n = 12; median -27.2%, bear bile -8.6%) contracted far below unregulated exotic pets and nocturnal optics (n = 11; median +0.1%, Holm P = 0.0061 vs statutory; thermal imagers +101.7%, corn snakes +48.8%). Bilingual Wikipedia decomposition confirms the -19.2% mammal divergence stemmed from a +28.6% global English surge while Chinese readership remained flat (+3.9%, P = 0.49). Residual gaps include 66.1% non-key-protected hunted species under secondary 'San-You' rules, -33.3 pp slang moderation loss and 2.2% mega-smuggling cash ratios alongside 102-month median imprisonment.
4. **Supply- and demand-side precision conservation blueprint**: Standardized 4-axis zoning partitions all 31 provinces into five zones (7 port/border provinces = 91.3% of located smuggling value; 8 corridors = 71.2% of poached individuals; 7 cores = 5-km reserve buffers), paired with a four-tier watchlist (2.95x coverage), 12-month calendar, wildlife-release regulation, beneficial-owner forfeiture and behaviour-informed demand reduction.

## Repository Contents

- `docs/index.html` & `docs/assets/`: Interactive portal and 10 publication figures (6 v6.4 Main Figures + 4 Extended Data Figures).
- `data/`: 65 aggregated, anonymized FAIR CSV tables (`V64_T01a..T02b`, `V63_T01..T07`, `V62_T01..T05`, `V50_T01..T07`, `V45_T01..T04`, `V42_T01..T07`, `V4_T01..T07` and spatial summaries). Raw point coordinates and personal identifiers are excluded.
- `code/reproduce_key_metrics.R`: Independent verification script reproducing headline metrics directly from `data/`.

## Verification

```bash
Rscript code/reproduce_key_metrics.R
```

## License

MIT License (code) and CC-BY 4.0 (aggregated public tables). Contact: Chenchen Ding (`chenchen.ding@pku.edu.cn`, ORCID `0000-0001-6706-7996`).
