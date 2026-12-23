# Diabetes-SQL-PowerBI-Analysis
End-to-end analysis of a 100k-row diabetes dataset using MySQL 8.0 and Power BI Desktop.

# Diabetes Cohort Analysis | MySQL & Power BI

An end-to-end clinical risk analysis of a 100,000-row diabetes dataset cleaned and aggregated in **MySQL 8.0** and visualized in **Power BI Desktop**.

![Diabetes Cohort Dashboard](dashboard/dashboard_preview.png)

## Project Structure
- `sql/` — MySQL setup, data cleaning, and summary aggregation scripts.
- `exports/` — Aggregated CSV outputs (`hba1c_summary`, `bmi_summary`, `smoking_status_summary`).
- `dashboard/` — Power BI report (`.pbix`) and dashboard preview image.

## Key Findings
- **Glycemic Control (HbA1c):** Diabetes prevalence spikes sharply in the `>=6.5` band (~25%), compared to ~8% in the prediabetes range (`5.7–6.4`) and ~0% in the normal range (`<5.7`).
- **Weight Status (BMI):** Prevalence climbs steadily across BMI categories, jumping more than 4× from normal weight (~4%) to obesity (~18%).
- **Smoking Status:** `former` smokers show the highest observed rate (~17%), likely reflecting confounding factors (such as age) or post-diagnosis behavior change. The `No Info` group shows the lowest rate (~4%), highlighting the impact of missing clinical documentation.

## Limitations
This analysis uses observational cross-sectional summary data. Flagged outliers were excluded in SQL prior to export. Results demonstrate **statistical association**, not causation.
