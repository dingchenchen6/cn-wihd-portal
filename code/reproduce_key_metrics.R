# Reproduce headline summary metrics from CN-WIHD v3.5 aggregated result tables
# Run from repository root: Rscript code/reproduce_key_metrics.R

data_dir <- "data"
stopifnot(dir.exists(data_dir))

t30 <- read.csv(file.path(data_dir, "V3_T30_wildlife_utilization_sector_valuation_2016_2026.csv"),
                stringsAsFactors = FALSE)
t13 <- read.csv(file.path(data_dir, "V3_T13_baidu_31province_telecoupling_matrix.csv"),
                stringsAsFactors = FALSE)
t31 <- read.csv(file.path(data_dir, "V3_T31_spatiotemporal_bias_taobao_origin_and_citizen_science.csv"),
                stringsAsFactors = FALSE)
t31 <- merge(t31, t13[, c("province_en", "total_area_km2")], by = "province_en", sort = FALSE)
t32 <- read.csv(file.path(data_dir, "V3_T32_douyin_temporal_recency_and_ngo_triangulation.csv"),
                stringsAsFactors = FALSE)
t29 <- read.csv(file.path(data_dir, "V3_T29_becker_quantile_regression_bootstrap.csv"),
                stringsAsFactors = FALSE)
inv <- read.csv(file.path(data_dir, "database_inventory.csv"), stringsAsFactors = FALSE)

cat("CN-WIHD v3.5 public archive verification\n")
cat(sprintf("Database objects: %d tables, %d views\n",
            sum(inv$object_type == "table"), sum(inv$object_type == "view")))
cat(sprintf("Valuation pathways tabulated: %d\n", nrow(t30)))
cat(sprintf("Provinces in spatial bias control table: %d (GBIF obs = %s)\n",
            nrow(t31), format(sum(t31$gbif_total_terrestrial_vert, na.rm = TRUE), big.mark = ",")))

# Verify provincial Spearman correlations and partial correlation controlling for GBIF effort + GDP
rho_tb <- cor.test(t31$baidu_illegal_cons_mean, t31$taobao_total_listings, method = "spearman", exact = FALSE)
cat(sprintf("Baidu demand vs Taobao shipping origins: rho = %.3f, P = %.3e\n",
            rho_tb$estimate, rho_tb$p.value))

pcor_log <- function(x, y, z1, z2) {
  rx <- resid(lm(log1p(x) ~ log1p(z1) + log(z2)))
  ry <- resid(lm(log1p(y) ~ log1p(z1) + log(z2)))
  cor.test(rx, ry)
}
pc_smug <- pcor_log(t31$baidu_illegal_cons_mean, t31$crossborder_records,
                    t31$gbif_total_terrestrial_vert, t31$mean_gdp_pc)
pc_hunt <- pcor_log(t31$baidu_illegal_cons_mean,
                    t31$offline_verdicts / (t31$total_area_km2 / 10000),
                    t31$gbif_total_terrestrial_vert, t31$mean_gdp_pc)
pc_tb   <- pcor_log(t31$baidu_illegal_cons_mean, t31$taobao_total_listings,
                    t31$gbif_total_terrestrial_vert, t31$mean_gdp_pc)
cat(sprintf("Partial r (Baidu vs Smuggling | GBIF + GDP): r = %.3f, P = %.4f\n",
            pc_smug$estimate, pc_smug$p.value))
cat(sprintf("Partial r (Baidu vs Hunting   | GBIF + GDP): r = %.3f, P = %.4f\n",
            pc_hunt$estimate, pc_hunt$p.value))
cat(sprintf("Partial r (Baidu vs Taobao    | GBIF + GDP): r = %.3f, P = %.4f\n",
            pc_tb$estimate, pc_tb$p.value))

# Verify upper-tail Beckerian quantile deterrence elasticities
qr90 <- t29[!is.na(t29$tau) & abs(t29$tau - 0.9) < 1e-6, c("outcome", "elasticity_log10val", "boot2000_ci_low", "boot2000_ci_high")]
print(qr90, row.names = FALSE)

# Verify Douyin 2024-2026 recency concentration
dy <- t32[t32$module == "Douyin_Default_PubYear_Decay", ]
share_2426 <- sum(dy$primary_metric[as.integer(dy$group_or_year) >= 2024])
cat(sprintf("Douyin default-ranked share in 2024-2026: %.1f%%\n", share_2426))

# Verify CN-WIHD v3.5 19-year six-platform longitudinal panel & enforcement scissors
t33 <- read.csv(file.path(data_dir, "V3_T33_six_platforms_annual_panel_2008_2026.csv"), stringsAsFactors = FALSE)
t34 <- read.csv(file.path(data_dir, "V3_T34_six_platforms_its_policy_and_exposure_models.csv"), stringsAsFactors = FALSE)
emg_pre  <- sum(t33$total_events[t33$policy_era == "1_Open_Pre2017" & t33$platform_group %in% c("Douyin_Kuaishou", "Xiaohongshu")])
tot_pre  <- sum(t33$total_events[t33$policy_era == "1_Open_Pre2017"])
emg_2326 <- sum(t33$total_events[t33$policy_era == "4_Qingfeng_Wangdun" & t33$platform_group %in% c("Douyin_Kuaishou", "Xiaohongshu")])
tot_2326 <- sum(t33$total_events[t33$policy_era == "4_Qingfeng_Wangdun"])
cat(sprintf("Emerging Douyin/Kuaishou + Xiaohongshu share: %.1f%% (2008-16) -> %.1f%% (2023-26)\n",
            100 * emg_pre / tot_pre, 100 * emg_2326 / tot_2326))
or20 <- t34[t34$model_name == "Logit_EmergingShare_AllVerified" & t34$term == "post_2020", ]
cat(sprintf("Post-2020 emerging channel displacement OR = %.3f (95%% CI %.3f-%.3f, P = %.3e)\n",
            or20$irr_or, or20$ci_low, or20$ci_high, or20$p_value))
