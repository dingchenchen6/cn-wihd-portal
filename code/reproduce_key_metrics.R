#!/usr/bin/env Rscript
# Verify core CN-WIHD v4.0 aggregated metrics from public data/ tables.
suppressPackageStartupMessages(library(jsonlite))

data_dir <- "data"
meta <- fromJSON(file.path(data_dir, "V4_SUMMARY_KEY_METRICS.json"))
t01b <- read.csv(file.path(data_dir, "V4_T01b_terrestrial_blindspots_by_class.csv"))
t07b <- read.csv(file.path(data_dir, "V4_T07b_crossborder_case_level_quantiles.csv"))
t05e <- read.csv(file.path(data_dir, "V4_T05e_provincial_31_partial_corr_holm.csv"))

cat("=== CN-WIHD v4.0 Public Metric Verification ===\n")
cat(sprintf("Strictly terrestrial vertebrates: %d (marine excluded: %d)\n",
            meta$terrestrial_species_total, meta$marine_species_excluded))
cat(sprintf("Verified 2021 protected terrestrial species: %d (legacy: %d)\n",
            meta$verified_law21_terrestrial, meta$legacy_law21_terrestrial))
cat(sprintf("Observed hunted unprotected: %d / %d (observed triple blind: %d)\n",
            meta$obs_hunted_unprotected, meta$obs_hunted_terrestrial, meta$obs_hunted_triple_blind))
cat(sprintf("Unbiased 126-mo bilingual panel: %d species\n", meta$unbiased_bilingual_126_panel_species))
cat(sprintf("Dual-solver max diff (br vs fnb): %.2e\n", meta$dual_solver_max_diff))
print(t05e[, c("metric", "r", "p_holm", "loo_min_r", "loo_max_r")])
print(subset(t07b, scenario == "single_row" & term %in% c("tau_50", "tau_90", "q90_minus_q50"))[, c("outcome", "n_cases", "term", "estimate", "lo_95", "hi_95")])
