#!/usr/bin/env Rscript
# Verification script for headline CN-WIHD v6.3 statistics from public data/.

data_dir <- file.path("data")
stopifnot(dir.exists(data_dir))

v50_t02 <- read.csv(file.path(data_dir, "V50_T02_prefecture_336_individuals_hotspots.csv"))
v50_t03 <- read.csv(file.path(data_dir, "V50_T03_crossborder_value_tiers_and_calibration.csv"))
v50_t04 <- read.csv(file.path(data_dir, "V50_T04_31provinces_precision_management_zoning.csv"))
t01b    <- read.csv(file.path(data_dir, "V42_T01b_terrestrial_blindspots_reconciled_cites.csv"))
t02f    <- read.csv(file.path(data_dir, "V42_T02f_phylopath_4class_averaged_paths.csv"))
ffh     <- read.csv(file.path(data_dir, "V45_T01_far_from_home_species_audited.csv"))
v62_t01 <- read.csv(file.path(data_dir, "V62_T01_prefecture_top30_ranking_divergence.csv"))
v62_t02 <- read.csv(file.path(data_dir, "V62_T02_use_x_class_and_binary_heterogeneity.csv"))
v62_t03 <- read.csv(file.path(data_dir, "V62_T03_camera_trap_clean_37vs16_and_timewindow.csv"))
v62_t04 <- read.csv(file.path(data_dir, "V62_T04_gbif_turtle_sensitivity.csv"))
v62_t05 <- read.csv(file.path(data_dir, "V62_T05_cites_source_separated_summary_for_ST4.csv"))

v63_t01 <- read.csv(file.path(data_dir, "V63_T01_amphibia_and_4class_range_missing_audit.csv"))
v63_t02 <- read.csv(file.path(data_dir, "V63_T02_camera_1991_attribution_decomposition.csv"))
v63_t03 <- read.csv(file.path(data_dir, "V63_T03_prefecture_336_verdicts_vs_individuals_drivers.csv"))
v63_t04 <- read.csv(file.path(data_dir, "V63_T04_baidu_pretrend_and_2018_19_vs_2022_25.csv"))
v63_t05 <- read.csv(file.path(data_dir, "V63_T05_gbif_functional_guilds_and_rarefied_richness.csv"))
v63_t06 <- read.csv(file.path(data_dir, "V63_T06_wikipedia_zh_vs_en_and_covid_decomposition.csv"))
v63_t07 <- read.csv(file.path(data_dir, "V63_T07_smuggling_telecoupling_lag_and_imprisonment_424cases.csv"))

cat(sprintf("Prefectures (n=%d): %d verdicts | %s individuals | Top-30 share = %.1f%% (overlap w/ verdict top-30 = %d)\n",
            nrow(v50_t02), sum(v50_t02$all_verd_vert), format(sum(v50_t02$all_indi_vert), big.mark = ","),
            100 * v50_t02$cum_indi_share[30], v62_t01$overlap_with_indi_top30[1]))

vf <- subset(v63_t03, response == "verdicts_vert_all" & predictor == "z_forest")
ia <- subset(v63_t03, response == "individuals_vert_all" & predictor == "z_artif")
ig <- subset(v63_t03, response == "individuals_vert_all" & predictor == "z_gdp")
cat(sprintf("Prefecture driver reversal: verdicts forest=%+.3f (P=%.4f) vs individuals artificial=%+.3f (P=%.4f), GDP=%+.3f (P=%.4f)\n",
            vf$beta, vf$p, ia$beta, ia$p, ig$beta, ig$p))

mega <- subset(v50_t03, val_tier == ">=10M RMB")
for_row <- subset(v63_t07, grepl("^Foreign", metric))
lag_row <- subset(v63_t07, grepl("mega >=10M", metric))
imp_row <- subset(v63_t07, grepl("imprisonment", metric))
cat(sprintf("Smuggling (n=%d valued): RMB %.3fB | Foreign=%.1f%% | Mega >=10M (n=%d): %.1f%% value, %.1f%% cash ratio, %.0f-mo prison, %.1f-yr lag\n",
            sum(v50_t03$n_cases), sum(v50_t03$total_value_m_rmb) / 1000, for_row$share_or_secondary,
            mega$n_cases, mega$share_value_pct, mega$med_comb_ratio_pct, imp_row$stat_primary, lag_row$stat_primary))

tot <- subset(t01b, class_name == "All_Terrestrial_Vertebrates")
cat(sprintf("Terrestrial species: %d | Law21: %d | CITES: %d | Obs hunted: %d | Non-key: %d | Triple blind: %d\n",
            tot$n_terrestrial, tot$verified_law21_terr, tot$cites_reconciled_terr,
            tot$n_obs_hunted_terr, tot$obs_hunted_unprotected_n, tot$obs_hunted_triple_blind_n))

amp <- subset(v63_t01, spec == "SingleClass_Amphibia")
mam <- subset(v63_t01, spec == "SingleClass_Mammalia")
cat(sprintf("Single-class risk slopes: Mammalia=%+.3f (P=%.2e) | Amphibia=%+.3f (P=%.2f; %d IUCN-hunted unflagged, %.1f%% <20k km2)\n",
            mam$use_slope, mam$p, amp$use_slope, amp$p, amp$iucn51_thr_coded_use0_n, amp$narrow_20k_pct))

ct_t <- subset(v62_t03, model == "Stratified_Threatened_37spp" & term == "foot")
ct_j <- subset(v63_t02, model == "Joint_53spp_foot_x_thr_plus_mass" & term == "foot:thr_strict")
ct_m <- subset(v63_t02, model == "Joint_53spp_foot_x_thr_plus_mass" & term == "foot:log_mkg")
cat(sprintf("Camera edge pressure (n=1,991): 37 threatened=%+.3f (P=%.4f) | Joint w/ mass: foot:thr=%+.3f (P=%.4f), foot:mass=%+.3f (P=%.4f)\n",
            ct_t$beta, ct_t$p, ct_j$beta, ct_j$p, ct_m$beta, ct_m$p))

exo <- subset(ffh, is_native_cn == 0)
g20_25 <- subset(v63_t05, year >= 2020 & year <= 2025)
g19_25 <- subset(v63_t05, year >= 2019 & year <= 2025)
cat(sprintf("China GBIF non-native: %d obs (%d spp; turtles %.2f%% all, %.2f%% excl. T. scripta) | 2020-25 T.scripta+bullfrog=%.1f%% | Rarefied m=50: %.2f-%.2f spp\n",
            sum(exo$n_gbif_obs), nrow(exo), v62_t04$exotic_share_pct[1], v62_t04$exotic_share_pct[2],
            100 * sum(g20_25$slider_obs + g20_25$bullfrog_obs) / sum(g20_25$exo_obs),
            min(g19_25$rarefied_exo_m50), max(g19_25$rarefied_exo_m50)))

wm <- subset(v63_t06, spec == "Mammalia_food_med_ALL")
wn <- subset(v63_t06, spec == "Mammalia_food_med_NO_COVID")
cat(sprintf("Wikipedia food/med mammals: diff=%+.1f%% (zh=%+.1f%% P=%.3f vs en=%+.1f%% P=%.2e; no-COVID en=%+.1f%%)\n",
            wm$diff_pct, wm$zh_only_pct, wm$zh_p, wm$en_only_pct, wm$en_p, wn$en_only_pct))

br <- subset(v63_t04, keyword_en == "Bamboo rat")
th <- subset(v63_t04, grepl("^Thermal", keyword_en))
bb <- subset(v63_t04, keyword_en == "Bear bile")
cat(sprintf("Baidu 2022-25 vs 2018-19: Bamboo rat %+.1f%% | Bear bile %+.1f%% | Thermal imager %+.1f%%\n",
            br$chg_22_25_vs_18_19_pct, bb$chg_22_25_vs_18_19_pct, th$chg_22_25_vs_18_19_pct))

cat(sprintf("CITES 1981-2024 total records: %s (seized-source trade I = %s)\n",
            format(sum(v62_t05$total_rows), big.mark = ","), format(sum(v62_t05$I_seized_source_trade), big.mark = ",")))

z12 <- subset(v50_t04, management_zone %in% c("Z1_Urban_Port_Hub", "Z2_Border_Smuggling_Frontier"))
z3  <- subset(v50_t04, management_zone == "Z3_Domestic_Harvest_Corridor")
cat(sprintf("Precision zoning (31 prov): Z1+Z2 (n=%d) = %.1f%% located smuggling | Z3 (n=%d) = %.1f%% poached ind.\n",
            nrow(z12), 100 * sum(z12$cb_value_m_rmb) / sum(v50_t04$cb_value_m_rmb),
            nrow(z3), 100 * sum(z3$indi_all) / sum(v50_t04$indi_all)))

cat("CN-WIHD v6.3 verification completed successfully.\n")
