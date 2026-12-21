#!/usr/bin/env Rscript
# Verification script for key CN-WIHD v4.2 summary statistics from public data/.

suppressPackageStartupMessages({
  library(jsonlite)
})

data_dir <- file.path("data")
stopifnot(dir.exists(data_dir))

t01b <- read.csv(file.path(data_dir, "V42_T01b_terrestrial_blindspots_reconciled_cites.csv"))
t02f <- read.csv(file.path(data_dir, "V42_T02f_phylopath_4class_averaged_paths.csv"))
t03b <- read.csv(file.path(data_dir, "V42_T03b_camera_trap_footprint_vs_judicial_contrast.csv"))
t04a <- read.csv(file.path(data_dir, "V42_T04a_wiki_2020_utilization_heterogeneity.csv"))
t05a <- read.csv(file.path(data_dir, "V42_T05a_provincial_31_pop_confounding_corrected.csv"))
t07  <- read.csv(file.path(data_dir, "V42_T07_sentencing_quantiles_hardened_2000boot.csv"))

tot <- subset(t01b, class_name == "All_Terrestrial_Vertebrates")
cat(sprintf("Terrestrial species: %d | Verified 2021 law: %d | CITES: %d | Obs hunted: %d | Unprotected: %d | Obs triple blind: %d | Pred-only blind: %d\n",
            tot$n_terrestrial, tot$verified_law21_terr, tot$cites_reconciled_terr,
            tot$n_obs_hunted_terr, tot$obs_hunted_unprotected_n,
            tot$obs_hunted_triple_blind_n, tot$pred_only_triple_blind_n))

m_th <- subset(t02f, class == "Mammalia" & from == "T" & to == "H")
m_ut <- subset(t02f, class == "Mammalia" & from == "U" & to == "T")
cat(sprintf("Mammalia phylopath (n=%d, C=%.2f, P=%.3f): U->T = %+.3f; T->H = %+.3f\n",
            m_th$n_species, m_th$top_C, m_th$top_P, m_ut$coef, m_th$coef))

q_tot <- subset(t07, spec == "TotalMoney_FinePlusForfeit_LegalCovs" & term == "tau_50")
q_pri <- subset(t07, spec == "Prison_InclLife240_Base" & term == "q90_minus_q50")
cat(sprintf("Fine+forfeiture median elasticity (n=%d): %.3f [%.3f, %.3f]\n",
            q_tot$n_cases, q_tot$estimate, q_tot$lo_95, q_tot$hi_95))
cat(sprintf("Imprisonment q90-q50 incl. life=240m (n=%d): %.3f [%.3f, %.3f]\n",
            q_pri$n_cases, q_pri$estimate, q_pri$lo_95, q_pri$hi_95))

cat("Verification completed successfully.\n")
