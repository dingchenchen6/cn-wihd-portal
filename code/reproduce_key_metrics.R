#!/usr/bin/env Rscript
# Verification script for headline CN-WIHD v6.2 statistics from public data/.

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

cat(sprintf("Prefectures (n=%d): %d verdicts | %s individuals | Top-30 share = %.1f%% (overlap w/ verdict top-30 = %d)
",
            nrow(v50_t02), sum(v50_t02$all_verd_vert), format(sum(v50_t02$all_indi_vert), big.mark = ","),
            100 * v50_t02$cum_indi_share[30], v62_t01$overlap_with_indi_top30[1]))
mega <- subset(v50_t03, val_tier == ">=10M RMB")
cat(sprintf("Smuggling valued cases (n=%d): RMB %.3fB | >=10M tier (n=%d): %.1f%% value, %.1f%% median fine+forf ratio
",
            sum(v50_t03$n_cases), sum(v50_t03$total_value_m_rmb) / 1000,
            mega$n_cases, mega$share_value_pct, mega$med_comb_ratio_pct))

tot <- subset(t01b, class_name == "All_Terrestrial_Vertebrates")
cat(sprintf("Terrestrial species: %d | Law21: %d | CITES: %d | Obs hunted: %d | Unprotected: %d | Triple blind: %d
",
            tot$n_terrestrial, tot$verified_law21_terr, tot$cites_reconciled_terr,
            tot$n_obs_hunted_terr, tot$obs_hunted_unprotected_n, tot$obs_hunted_triple_blind_n))

m_th <- subset(t02f, class == "Mammalia" & from == "T" & to == "H")
ct_t <- subset(v62_t03, model == "Stratified_Threatened_37spp" & term == "foot")
ct_j <- subset(v62_t03, model == "Joint_AllYears_53spp" & term == "foot:thr_strict")
cat(sprintf("Use x Class LRT chi-sq = %.2f (P=%.5f) | Mammalia rarity feedback: %+.3f
",
            v62_t02$lrt_chisq[1], v62_t02$lrt_p[1], m_th$coef))
cat(sprintf("Clean 37 threatened mammal 5-km HFP: %+.3f (P=%.4f) | Joint diff vs 16 tolerant: %+.3f (P=%.4f)
",
            ct_t$beta, ct_t$p, ct_j$beta, ct_j$p))

exo <- subset(ffh, is_native_cn == 0)
cat(sprintf("China GBIF non-native sightings: %d across %d species (turtles: %.2f%% all, %.2f%% excl. T. scripta)
",
            sum(exo$n_gbif_obs), nrow(exo), v62_t04$exotic_share_pct[1], v62_t04$exotic_share_pct[2]))
cat(sprintf("CITES 1981-2024 total records: %s (seized-source trade I = %s)
",
            format(sum(v62_t05$total_rows), big.mark = ","), format(sum(v62_t05$I_seized_source_trade), big.mark = ",")))

z12 <- subset(v50_t04, management_zone %in% c("Z1_Urban_Port_Hub", "Z2_Border_Smuggling_Frontier"))
z3  <- subset(v50_t04, management_zone == "Z3_Domestic_Harvest_Corridor")
cat(sprintf("Precision zoning (31 prov): Z1+Z2 (n=%d) = %.1f%% located smuggling | Z3 (n=%d) = %.1f%% poached ind.
",
            nrow(z12), 100 * sum(z12$cb_value_m_rmb) / sum(v50_t04$cb_value_m_rmb),
            nrow(z3), 100 * sum(z3$indi_all) / sum(v50_t04$indi_all)))

cat("CN-WIHD v6.2 verification completed successfully.
")
