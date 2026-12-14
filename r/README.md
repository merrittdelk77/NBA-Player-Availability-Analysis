# R statistical analysis

Original SOARS research by Merritt Delk (2026), mentored by Dr. Qing Wang. AI-assisted organization and documentation were performed after the original research. The original statistical formulas and outcome coding are retained.

## Run instructions

Open RStudio with the repository root as the working directory. Install dependencies once: `install.packages(c("ggplot2", "dplyr", "tidyr"))`. Put the following original CSVs in a local `data/` folder, or set `NBA_DATA_DIR` to their directory:

- NBA_Workload_Availability_Master_Dataset_06_05_26.csv
- non_top20_analysis.csv
- availability_restructured.csv
- non_top20_availability_clean.csv

Run these scripts in order in the same R session (later scripts depend on objects created earlier):

```r
for (f in sort(list.files("r", pattern = "[.]R$", full.names = TRUE))) {
  source(f, echo = TRUE, print.eval = TRUE)
}
```

## Changes and limitations

- Removed duplicate exploratory commands, local paths, undefined-object references, and the initial availability t-test that cannot run because unavailable observations lack prior minutes.
- Explicitly converted availability and back-to-back fields to character where the original comparisons require text.
- Calculated the Non-Top-20 visualization means from the original dataset rather than hardcoding them.
- The logistic models predict unavailability (False is the second factor level). The initial rolling workload variable may include current-game minutes; the original regression is retained and should not be interpreted as a prospective prediction model.
- Repeated observations within players may violate independence assumptions; associations are not causal.
- R was not available in the preparation environment, so these scripts have not been executed or validated end to end. Review and run locally before publishing. No CSVs are included in this package.
