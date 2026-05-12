# Reproducible analysis template for
# "From Authority to Visibility"
#
# Run from the repository root:
# Rscript src/reproduce_analysis.R

required_packages <- c("readxl", "dplyr", "readr", "broom", "sandwich", "lmtest")
missing_packages <- required_packages[!vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_packages) > 0) {
  stop(
    "Install missing packages first: ",
    paste(missing_packages, collapse = ", "),
    call. = FALSE
  )
}

library(readxl)
library(dplyr)
library(readr)
library(broom)
library(sandwich)
library(lmtest)

data_path <- file.path("data", "raw", "dataset_algorithmic_persuasion_10000.xlsx")
if (!file.exists(data_path)) {
  stop("Dataset not found at: ", data_path, call. = FALSE)
}

outputs_dir <- "outputs"
dir.create(outputs_dir, showWarnings = FALSE, recursive = TRUE)

posts <- read_excel(data_path, sheet = "data")
codebook <- read_excel(data_path, sheet = "codebook")

promotional <- posts %>%
  filter(content_type == "promotional") %>%
  mutate(
    post_format = factor(post_format),
    verified = factor(verified),
    clicks_per_1000_reach = if_else(reach > 0, 1000 * link_clicks / reach, NA_real_),
    saves_per_1000_reach = if_else(reach > 0, 1000 * saves / reach, NA_real_),
    authority_tier = ntile(authority_log, 3),
    feedback_tier = ntile(persuasive_power_index, 3),
    amplification_tier = ntile(algorithmic_amplification_index, 3)
  )

clustered_table <- function(model, cluster_vector) {
  vcov_clustered <- vcovCL(model, cluster = cluster_vector, type = "HC1")
  ct <- coeftest(model, vcov. = vcov_clustered)
  out <- as.data.frame(ct)
  out$term <- rownames(out)
  rownames(out) <- NULL
  names(out) <- c("estimate", "std_error", "statistic", "p_value", "term")
  out %>%
    select(term, estimate, std_error, statistic, p_value) %>%
    mutate(
      r_squared = summary(model)$r.squared,
      adj_r_squared = summary(model)$adj.r.squared,
      n = nobs(model)
    )
}

sample_summary <- promotional %>%
  summarize(
    posts = n(),
    unique_influencers = n_distinct(influencer_id),
    mean_authority_log = mean(authority_log, na.rm = TRUE),
    mean_persuasive_power_index = mean(persuasive_power_index, na.rm = TRUE),
    mean_algorithmic_amplification_index = mean(algorithmic_amplification_index, na.rm = TRUE),
    mean_engagement_success_index = mean(engagement_success_index, na.rm = TRUE),
    mean_click_through_rate = mean(click_through_rate, na.rm = TRUE),
    mean_clicks_per_1000_reach = mean(clicks_per_1000_reach, na.rm = TRUE),
    mean_saves_per_1000_reach = mean(saves_per_1000_reach, na.rm = TRUE)
  )

content_type_counts <- posts %>%
  count(content_type, name = "posts") %>%
  mutate(share = posts / sum(posts))

post_format_counts <- posts %>%
  count(post_format, name = "posts") %>%
  mutate(share = posts / sum(posts))

# H1-H3: authority, early feedback, and their interaction predicting amplification.
amplification_model <- lm(
  algorithmic_amplification_index ~ authority_log * persuasive_power_index +
    verified + account_age_years + post_format,
  data = promotional
)

# Broad engagement outcome model.
engagement_success_model <- lm(
  engagement_success_index ~ algorithmic_amplification_index + authority_log +
    persuasive_power_index + verified + account_age_years + post_format,
  data = promotional
)

# Efficiency outcome models.
ctr_model <- lm(
  click_through_rate ~ algorithmic_amplification_index + authority_log +
    persuasive_power_index + verified + account_age_years + post_format,
  data = promotional
)

clicks_per_1000_model <- lm(
  clicks_per_1000_reach ~ algorithmic_amplification_index + authority_log +
    persuasive_power_index + verified + account_age_years + post_format,
  data = promotional
)

saves_per_1000_model <- lm(
  saves_per_1000_reach ~ algorithmic_amplification_index + authority_log +
    persuasive_power_index + verified + account_age_years + post_format,
  data = promotional
)

write_csv(codebook, file.path(outputs_dir, "codebook.csv"))
write_csv(sample_summary, file.path(outputs_dir, "sample_summary.csv"))
write_csv(content_type_counts, file.path(outputs_dir, "content_type_counts.csv"))
write_csv(post_format_counts, file.path(outputs_dir, "post_format_counts.csv"))
write_csv(clustered_table(amplification_model, promotional$influencer_id), file.path(outputs_dir, "model_amplification_clustered.csv"))
write_csv(clustered_table(engagement_success_model, promotional$influencer_id), file.path(outputs_dir, "model_engagement_success_clustered.csv"))
write_csv(clustered_table(ctr_model, promotional$influencer_id), file.path(outputs_dir, "model_ctr_clustered.csv"))
write_csv(clustered_table(clicks_per_1000_model, promotional$influencer_id), file.path(outputs_dir, "model_clicks_per_1000_clustered.csv"))
write_csv(clustered_table(saves_per_1000_model, promotional$influencer_id), file.path(outputs_dir, "model_saves_per_1000_clustered.csv"))

message("Analysis files written to: ", normalizePath(outputs_dir))
