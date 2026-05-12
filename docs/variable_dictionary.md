# Variable dictionary

This file summarizes the main constructs used in the final paper and presentation. For the complete workbook codebook, see `docs/dataset_codebook.md`.

| Construct | Variable or measure | Description |
|---|---|---|
| Influencer authority | `authority_log` | Natural log of follower count; used as the source-level authority measure. |
| Influencer authority | `verified` | Indicator for verified account status. |
| Influencer authority control | `account_age_years` | Account tenure in years. |
| Early feedback | `persuasive_power_index` | Weighted z-score composite of early likes, comments, and shares. |
| Early feedback inputs | `early_likes`, `early_comments`, `early_shares` | Audience response during the early engagement window. |
| Algorithmic amplification | `algorithmic_amplification_index` | Weighted composite of reach, impressions, persistence, and impressions per reach. |
| Visibility indicators | `reach`, `impressions`, `impressions_per_reach`, `exposure_persistence_hours`, `reach_growth_rate` | Visibility and distribution measures used to represent platform amplification. |
| Engagement success | `engagement_success_index` | Composite of clicks, saves, and profile visits. |
| Efficiency outcome | `click_through_rate` | `link_clicks / reach`. |
| Efficiency outcome | Clicks per 1,000 reach | Engineered KPI: `1000 * link_clicks / reach`. |
| Efficiency outcome | Saves per 1,000 reach | Engineered KPI: `1000 * saves / reach`. |
| Control | `post_format` | Image, video, or carousel. |
| Scope filter | `content_type` | Informational, experiential, or promotional. The primary analysis uses promotional posts. |

## Feature engineering

```text
Clicks per 1,000 Reach = 1000 * (Link Clicks / Reach)
Saves per 1,000 Reach  = 1000 * (Saves / Reach)
```

These normalized metrics are used because raw clicks and saves increase mechanically with reach. Normalized efficiency metrics help separate scale from conversion intensity.
