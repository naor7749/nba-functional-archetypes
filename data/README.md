# Data

Raw and processed datasets are intentionally excluded from this repository.

The project uses player-level data collected through the `nba_api` package and manually constructed team-level season result tables inside the data-collection notebook.

## Expected analysis inputs

The 2023-24 analysis expects:

```text
df_clean_final.csv
nba_2023_season.csv
```

The 2024-25 analysis expects:

```text
df_clean_final_2024.csv
nba_2024_season.csv
```

For convenience, the public 2024-25 notebook also accepts `df_clean_2024.csv`, which is a filename produced by one version of the data-collection notebook.

## Recommended workflow

1. Run `notebooks/01_data_collection.ipynb` in Google Colab.
2. Keep the generated CSV files in the notebook working directory or upload them before running the analysis notebooks.
3. Run the season analysis notebooks in chronological order.

Because NBA endpoints and upstream APIs may change over time, exact reruns can depend on API availability and package versions.
