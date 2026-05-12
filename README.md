![Project cover](assets/cover.png)

# From Authority to Visibility

**How persuasive signals, early feedback, and algorithmic amplification shape engagement outcomes**

This repository contains a GitHub-ready version of a BANA 698 graduate project at California State University, Northridge. The project studies how influencer authority and early audience feedback relate to algorithmic amplification, and how amplification relates to engagement success and conversion efficiency in promotional social media posts.

## Authors

- Abhinav Varma Konderu
- Siddharth Reddy Maddi
- Sharon Brandon Das

## Project overview

Promotional performance on social media depends on more than message quality or creator credibility. A post must also receive enough algorithmic visibility to move beyond the creator's baseline audience. This project separates four constructs that are often blended together in prior work:

1. Influencer authority: who posted the content.
2. Early feedback: how the initial audience responded.
3. Algorithmic amplification: whether the platform expanded distribution.
4. Outcomes: broad engagement success versus per-exposure efficiency.

The study uses an observational, post-level social media dataset and focuses the main analysis on promotional posts.

## Research question

How do influencer authority and early persuasive feedback relate to algorithmic amplification, and how does amplification relate to both engagement success and conversion efficiency in promotional social media posts?

## Data and scope

- Full dataset: 10,000 social media posts.
- Variables: 35 variables in the data sheet.
- Workbook sheets: `data` and `codebook`.
- Date range: 2024-01-01 to 2025-12-30.
- Primary analysis sample: 2,467 promotional posts.
- Unique influencers in the full dataset: 800.
- Unique influencers in the promotional sample: 759.
- Unit of analysis: individual post.
- Post formats: image, video, and carousel.

The dataset is included in `data/raw/dataset_algorithmic_persuasion_10000.xlsx`. Before making this repository public, confirm that the dataset is approved for public sharing.

## Methodology

The analysis combines descriptive diagnostics, feature engineering, tier-based comparisons, visualizations, and ordinary least squares regression with standard errors clustered by influencer ID.

Core variables and outcomes include:

- Authority Log.
- Persuasive Power Index.
- Algorithmic Amplification Index.
- Engagement Success Index.
- Click-through rate.
- Clicks per 1,000 reach.
- Saves per 1,000 reach.
- Controls for post format, verified status, and account age.

The project is explanatory rather than predictive. Because the design is observational, the findings should be interpreted as associative rather than causal.

## Key findings

- Higher influencer authority is positively associated with algorithmic amplification.
- Stronger early feedback is positively associated with algorithmic amplification.
- Authority strengthens the feedback-to-amplification relationship; the Authority x Persuasive Power interaction is positive and statistically significant.
- Descriptive binned analyses suggest that higher amplification is associated with stronger broad engagement success.
- Efficiency outcomes decline as amplification increases, suggesting a trade-off between scale and per-exposure conversion performance.
- The results support separating broad success from efficiency instead of treating performance as one single outcome.

## Repository contents

```text
.
├── README.md
├── PROJECT_SUMMARY.md
├── AUTHORS.md
├── LICENSE
├── LICENSE_OPTIONS.md
├── CITATION.cff
├── GITHUB_UPLOAD_GUIDE.md
├── MANIFEST.md
├── .gitattributes
├── .gitignore
├── assets/
│   └── cover.png
├── data/
│   ├── README.md
│   └── raw/
│       └── dataset_algorithmic_persuasion_10000.xlsx
├── docs/
│   ├── FinalPaper.pdf
│   ├── CSUN_AB.pdf
│   ├── BANA698_Final_Presentation_FINAL.pptx
│   ├── BANA698_Final_Presentation_FINAL.pdf
│   ├── dataset_codebook.md
│   ├── dataset_profile.md
│   ├── paper_summary.md
│   ├── presentation_outline.md
│   ├── references.md
│   └── variable_dictionary.md
├── scripts/
│   └── upload_template.sh
└── src/
    ├── README.md
    └── reproduce_analysis.R
```

## How to use this repository

Open the final paper for the full research design, literature review, methodology, regression results, discussion, limitations, and references:

- `docs/FinalPaper.pdf`

Open the CSUN abstract/signature document:

- `docs/CSUN_AB.pdf`

Open the presentation in either PowerPoint or PDF format:

- `docs/BANA698_Final_Presentation_FINAL.pptx`
- `docs/BANA698_Final_Presentation_FINAL.pdf`

Use the Markdown files in `docs/` for a quick project summary, slide outline, dataset codebook, dataset profile, variable guide, and references.

## Reproducing the analysis

The included R script provides a reproducible analysis template for the Excel workbook:

```bash
Rscript src/reproduce_analysis.R
```

The script loads `data/raw/dataset_algorithmic_persuasion_10000.xlsx`, filters the promotional-post sample, engineers conversion-efficiency KPIs, estimates clustered OLS models, and writes output tables to `outputs/`.

## Limitations

The study is observational, so the results are associative rather than causal. The dataset does not include detailed creative-feature controls such as caption quality, visual quality, offer type, product category, or call-to-action strength. The Persuasive Power Index and Algorithmic Amplification Index were provided in the source dataset and could not be independently validated.

## Suggested citation

Konderu, A. V., Maddi, S. R., & Das, S. B. (2026). *From Authority to Visibility: How Persuasive Signals, Early Feedback, and Algorithmic Amplification Shape Engagement Outcomes*. California State University, Northridge.
