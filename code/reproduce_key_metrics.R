#!/usr/bin/env Rscript
# Verification script for headline CN-WIHD v5.1 statistics from public data/.

data_dir <- file.path("data")
stopifnot(dir.exists(data_dir))

v50_t02 <- read.csv(file.path(data_dir, "V50_T02_prefecture_336_individuals_hotspots.csv"))
v50_t03 <- read.csv(file.path(data_dir, "V50_T03_crossborder_value_tiers_and_calibration.csv"))
v50_t04 <- read.csv(file.path(data_dir, "V50_T04_31provinces_precision_management_zoning.csv"))
v50_t07 <- read.csv(file.path(data_dir, "V50_T07_policy_scenarios_quantitative_gains.csv"))
t01b    <- read.csv(file.path(data_dir, "V42_T01b_terrestrial_blindspots_reconciled_cites.csv"))
t02f    <- read.csv(file.path(data_dir, "V42_T02f_phylopath_4class_averaged_paths.csv"))
t03b    <- read.csv(file.path(data_dir, "V42_T03b_camera_trap_footprint_vs_judicial_contrast.csv"))
t07     <- read.csv(file.path(data_dir, "V42_T07_sentencing_quantiles_hardened_2000boot.csv"))
ffh     <- read.csv(file.path(data_dir, "V45_T01_far_from_home_species_audited.csv"))

cat(sprintf("Prefectures (n=%d): %d verdicts | %s individuals | Top-30 share = %.1f%%\n",
            nrow(v50_t02), sum(v50_t02$all_verd_vert), format(sum(v50_t02$all_indi_vert), big.mark = ","),
            100 * v50_t02$cum_indi_share[30]))
mega <- subset(v50_t03, val_tier == ">=10M RMB")
cat(sprintf("Smuggling valued cases (n=%d): RMB %.3fB | >=10M tier (n=%d): %.1f%% value, %.1f%% median fine+forf ratio\n",
            sum(v50_t03$n_cases), sum(v50_t03$total_value_m_rmb) / 1000,
            mega$n_cases, mega$share_value_pct, mega$med_comb_ratio_pct))

tot <- subset(t01b, class_name == "All_Terrestrial_Vertebrates")
cat(sprintf("Terrestrial species: %d | Law21: %d | CITES: %d | Obs hunted: %d | Unprotected: %d | Triple blind: %d\n",
            tot$n_terrestrial, tot$verified_law21_terr, tot$cites_reconciled_terr,
            tot$n_obs_hunted_terr, tot$obs_hunted_unprotected_n, tot$obs_hunted_triple_blind_n))

m_th <- subset(t02f, class == "Mammalia" & from == "T" & to == "H")
ct_t <- subset(t03b, grepl("CN_Threatened", group) & grepl("Footprint", predictor))
cat(sprintf("Mammalia rarity feedback: %+.3f | Threatened mammal 5-km HFP: %+.3f (P=%.4f)\n",
            m_th$coef, ct_t$beta, ct_t$p))

exo <- subset(ffh, is_native_cn == 0)
cat(sprintf("China GBIF strictly non-native sightings: %d across %d species (CITES matched: %d)\n",
            sum(exo$n_gbif_obs), nrow(exo), sum(exo$cites_cn_total_records > 0)))

z12 <- subset(v50_t04, management_zone %in% c("Z1_Urban_Port_Hub", "Z2_Border_Smuggling_Frontier"))
z3  <- subset(v50_t04, management_zone == "Z3_Domestic_Harvest_Corridor")
cat(sprintf("Precision zoning (31 prov): Z1+Z2 (n=%d) = %.1f%% located smuggling | Z3 (n=%d) = %.1f%% poached ind.\n",
            nrow(z12), 100 * sum(z12$cb_value_m_rmb) / sum(v50_t04$cb_value_m_rmb),
            nrow(z3), 100 * sum(z3$indi_all) / sum(v50_t04$indi_all)))

cat("CN-WIHD v5.1 verification completed successfully.\n")
