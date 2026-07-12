# NBA Functional Player Archetypes and Team Diversity

**Unsupervised learning, roster diversity, and cross-season stability in the modern NBA**

This project investigates whether modern NBA players can be described through data-driven functional archetypes rather than traditional positions, and whether the diversity of those archetypes within a team's roster is associated with team success.

The analysis covers two consecutive NBA seasons, **2023-24** and **2024-25**, and combines player-level performance data, unsupervised learning, Shannon entropy, feature selection, dimensionality reduction, and cross-season validation.

## Research questions

1. Can distinct NBA player archetypes be identified from unlabeled performance data?
2. Which statistical features define each archetype?
3. How do the archetypes relate to recognizable roles and styles of play?
4. Is greater roster diversity across functional archetypes associated with regular-season and playoff success?
5. Are the defining features stable across seasons, or does an adaptive season-specific model provide a better representation?

## Methodology

The workflow includes:

- Data collection through `nba_api`
- Player filtering and data cleaning
- Feature engineering, including a physical profile index and experience-based variables
- Feature screening using correlation analysis, RFE, Random Forest importance, and mutual information
- KMeans clustering
- Ward hierarchical clustering
- PCA and UMAP for dimensionality reduction and visual inspection
- Shannon entropy as a normalized roster diversity metric
- Correlation analysis against win percentage, regular-season rank, and playoff rank
- Cross-season comparison between fixed and adaptive feature definitions

Traditional positions were used as a benchmark against the functional archetypes.

## Key findings

### 2023-24: functional diversity strongly outperformed positional diversity

The strongest result appeared in the hierarchical-clustering diversity measure, which showed high correlations with all three team-success metrics.

| Diversity definition | Win percentage | Regular-season rank | Playoff rank |
|---|---:|---:|---:|
| Hierarchical archetypes | **0.83** | **0.79** | **0.77** |
| KMeans archetypes | **0.78** | **0.75** | **0.72** |
| Traditional positions | 0.31 | 0.33 | 0.30 |

![2023-24 correlation heatmap](figures/2023_24_correlation_heatmap.png)

### 2024-25: fixed definitions did not fully generalize

When the feature definitions selected in 2023-24 were applied unchanged to 2024-25, the relationships weakened considerably. The fixed hierarchical measure nearly lost its association with success, while KMeans retained a modest positive relationship, especially with playoff rank.

![2024-25 fixed-feature correlation heatmap](figures/2024_25_fixed_feature_correlation_heatmap.png)

### Adaptive feature selection recovered explanatory power

After rerunning feature selection for 2024-25, the hierarchical diversity measure again showed moderate to strong positive associations with team success. This suggests a tradeoff between **stability** and **informativeness**: fixed definitions are easier to generalize, but season-specific functional archetypes may better capture the current basketball environment.

| 2024-25 adaptive diversity definition | Win percentage | Regular-season rank | Playoff rank |
|---|---:|---:|---:|
| Hierarchical archetypes | **0.47** | **0.53** | **0.56** |
| KMeans archetypes | 0.36 | 0.37 | 0.29 |
| Traditional positions | 0.19 | 0.22 | 0.19 |

![2024-25 adaptive-feature correlation heatmap](figures/2024_25_adaptive_feature_correlation_heatmap.png)

## Main conclusion

The results support the idea that modern NBA roster construction can be described more meaningfully through functional player archetypes than through formal positions alone. However, the analysis also shows that these archetypes are not necessarily stable across seasons. Their explanatory value depends on the selected feature space and the context of the season being analyzed.

This makes the project less about finding one permanent classification system and more about demonstrating a dynamic analytical framework for understanding how player roles and roster composition evolve over time.

## Repository structure

```text
nba-functional-archetypes/
├── README.md
├── requirements.txt
├── .gitignore
├── GITHUB_UPLOAD.md
├── upload_to_github.ps1
├── notebooks/
│   ├── 01_data_collection.ipynb
│   ├── 02_analysis_2023_2024.ipynb
│   └── 03_analysis_2024_2025.ipynb
├── data/
│   └── README.md
├── figures/
│   ├── 2023_24_correlation_heatmap.png
│   ├── 2023_24_elbow_method.png
│   ├── 2023_24_silhouette_scores.png
│   ├── 2023_24_hierarchical_dendrogram.png
│   ├── 2023_24_kmeans_diversity_by_team.png
│   ├── 2023_24_hierarchical_diversity_by_team.png
│   ├── 2023_24_position_diversity_by_team.png
│   ├── 2024_25_fixed_feature_correlation_heatmap.png
│   └── 2024_25_adaptive_feature_correlation_heatmap.png
└── docs/
    └── final_report.pdf
```

## Running the notebooks

The notebooks were developed in Google Colab and can also be adapted to a local Jupyter environment.

```bash
python -m venv .venv
```

On Windows PowerShell:

```powershell
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

Run the notebooks in order:

1. `01_data_collection.ipynb`
2. `02_analysis_2023_2024.ipynb`
3. `03_analysis_2024_2025.ipynb`

The repository intentionally excludes raw and processed CSV files. See [`data/README.md`](data/README.md) for the expected filenames and workflow.

## Selected technical stack

`Python` · `pandas` · `NumPy` · `scikit-learn` · `SciPy` · `nba_api` · `Matplotlib` · `Seaborn` · `Plotly` · `UMAP`

## Limitations

The analysis is exploratory and correlational, not causal. It covers only two seasons and 30 teams per season, making the results sensitive to injuries, trades, tactical changes, and other season-specific events. The feature-selection process is also partly guided by team-success metrics, so the reported relationships should be interpreted as exploratory evidence rather than out-of-sample predictive performance.

## Academic report

The complete practicum report is available here: [`docs/final_report.pdf`](docs/final_report.pdf).

The public repository version of the report has the author's personal identification number removed for privacy.

## Author

**Naor Shem-Tov**

M.A. in Information Science and Applied AI, Bar-Ilan University
