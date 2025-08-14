# nyc_housing_analysis.R
# Self-contained R sample demonstrating data cleaning, EDA, and spatial mapping
# Author: Mohammad Abdul Razzaq
# Outputs saved to ./output

# ---- Dependency handling ----
needed <- c("sf", "ggplot2", "dplyr", "readr", "tibble")
for (pkg in needed) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg, repos = "https://cloud.r-project.org")
  }
}
library(sf)
library(ggplot2)
library(dplyr)
library(readr)
library(tibble)

# ---- Reproducibility ----
set.seed(42)

# ---- Create synthetic "NYC extent" and a neighborhood grid ----
# Bounding box roughly around NYC
bbox <- st_polygon(list(rbind(
  c(-74.10, 40.55),
  c(-73.70, 40.55),
  c(-73.70, 40.95),
  c(-74.10, 40.95),
  c(-74.10, 40.55)
))) |> st_sfc(crs = 4326)

# Create a grid (8x8) over the bbox
grid <- st_make_grid(bbox, n = c(8, 8), what = "polygons") |> st_as_sf()
grid <- grid |> mutate(neighborhood_id = dplyr::row_number(),
                       neighborhood = paste0("N", sprintf("%02d", neighborhood_id)))

# ---- Simulate neighborhood data ----
n <- nrow(grid)
households <- sample(800:6000, n, replace = TRUE)
rent_burden <- round(pmin(pmax(rnorm(n, mean = 0.36, sd = 0.10), 0.05), 0.80), 2)
median_income <- round(rlnorm(n, meanlog = log(65000), sdlog = 0.4), 0)

# Evictions scaled by households and rent burden (synthetic)
base_rate <- 0.02 + (rent_burden - 0.36) * 0.05
evictions <- rpois(n, lambda = pmax(1, round(households * pmax(base_rate, 0.001))))

df <- tibble(
  neighborhood = grid$neighborhood,
  households = households,
  rent_burden = rent_burden,
  median_income = median_income,
  evictions = evictions
) |>
  mutate(eviction_rate = round(100 * evictions / pmax(households, 1), 2))

# ---- Join to spatial grid ----
gdf <- grid |> left_join(df, by = "neighborhood")

# ---- Basic EDA ----
summary_tbl <- df |>
  summarize(
    neighborhoods = n(),
    households_total = sum(households),
    evictions_total = sum(evictions),
    eviction_rate_mean = mean(eviction_rate),
    rent_burden_mean = mean(rent_burden),
    median_income_median = median(median_income)
  )

# ---- Ensure output dir ----
out_dir <- "output"
if (!dir.exists(out_dir)) dir.create(out_dir, recursive = TRUE)

# Save summary stats
readr::write_csv(summary_tbl, file.path(out_dir, "summary_stats.csv"))

# ---- Plots ----
# 1) Choropleth: eviction rate by neighborhood
p_map <- ggplot(gdf) +
  geom_sf(aes(fill = eviction_rate), linewidth = 0.1, color = "white") +
  labs(title = "Synthetic NYC: Eviction Rate by Neighborhood",
       fill = "Evictions (%)",
       caption = "Synthetic data for demonstration only") +
  theme_minimal()

ggsave(filename = file.path(out_dir, "eviction_rate_map.png"), plot = p_map,
       width = 8, height = 6, dpi = 150)

# 2) EDA plots: histogram + scatter saved on one canvas
png(filename = file.path(out_dir, "eda_plots.png"), width = 1000, height = 800)
par(mfrow = c(2,1), mar = c(4,4,2,1))
hist(df$eviction_rate, main = "Distribution of Eviction Rate (%)", xlab = "Eviction Rate (%)")
plot(df$rent_burden, df$eviction_rate,
     xlab = "Rent Burden (share of income)", ylab = "Eviction Rate (%)",
     main = "Eviction Rate vs Rent Burden")
abline(lm(eviction_rate ~ rent_burden, data = df), lty = 2)
dev.off()

# ---- Print helpful console output ----
print("Summary statistics:")
print(summary_tbl)

message("Done. Artifacts saved in ./output:",
        "\n - eviction_rate_map.png",
        "\n - eda_plots.png",
        "\n - summary_stats.csv")
