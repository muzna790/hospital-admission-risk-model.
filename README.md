# Predicting Hospital Admission Risk from A&E Presentation

**Tools:** Stata 18 (`logistic`, `margins`/`marginsplot`, `lroc`, `estat gof`, `calibrationbelt`, `pmcalplot`, `bsvalidation`)

## Objective

Develop a logistic regression model to predict the probability of hospital
admission for patients presenting to an Accident & Emergency (A&E)
department, using routinely collected triage variables. The model was
internally validated on the development cohort (Hospital A) and then
**externally validated on an independent cohort (Hospital B)** to test how
well it generalises to a different patient population.

## Data

- **Hospital A (development cohort):** 10,452 A&E presentations.
  Variables: age, pulse, temperature, sex, triage severity, admission status.
- **Hospital B (external validation cohort):** 2,012 A&E presentations,
  same variable set, higher baseline admission rate (21.5% vs. 15.4% in
  Hospital A).

Both datasets are de-identified teaching datasets and are **not included**
in this repository. See `data/README.md` for the variable dictionary.

## Methods

1. **Descriptive analysis** — baseline characteristics table, distributions
   of continuous and categorical predictors.
2. **Model building**
   - Tested an age × severity interaction (contrast test, non-significant
     but retained on clinical/graphical grounds).
     ![Interaction Age*Severity](figures/interaction%20age%20and%20severity.png.png)
   - Investigated temperature's relationship with admission using quartile
     grouping, then confirmed a **U-shaped (non-linear) association** using
     a quadratic term and fractional polynomial plots.
   - Final multivariable model: age × severity interaction, quadratic
     temperature (centred), pulse, and sex.
3. **Internal validation (Hospital A)**
   - Discrimination: ROC curve, AUC.
   - Calibration: Hosmer-Lemeshow test, calibration belt, decile calibration
     plots (`pmcalplot`), bootstrap internal validation (`bsvalidation`).
     ![ROC curve Hospital A ](figures/Roc%20Curve%20Hospital%20A.png)
     ![Bootstrap Calibration hospital A](figures/bootstrap%20calibration%20hospital%20A.png)
     ![Calibration Plot Hospital A](figures/calibration%20plot%20(hospital%20A).png)
4. **External validation (Hospital B)**
   - Applied the Hospital A model directly to Hospital B and re-assessed
     discrimination and calibration.
     ![ROC curve - Hospital A model on Hospital B](figures/ROC%20curve%20-%20Hospital%20A%20model%20on%20Hospital%20B.png)
    
5. **Recalibration**
   - Since discrimination held up but calibration did not, the model's
     **intercept was re-estimated on Hospital B** (linear predictor's slope
     held fixed) — a standard, lightweight fix for transporting a risk model
     to a new setting without rebuilding it from scratch.
     ![Comparison ](figures/comparison.png)

## Key Findings

| | Hospital A (internal) | Hospital B, original model | Hospital B, recalibrated |
|---|---|---|---|
| AUC (discrimination) | 0.797 | 0.807 | 0.807 (unchanged) |
| Calibration | Good in low/mid-risk range; slight miscalibration at extremes | Significant underestimation of risk in low–moderate risk range | Substantially improved; residual miscalibration only in a narrower moderate-risk band |

- **Severity** was the strongest predictor: severe patients had roughly
  7.5–8.5x the odds of admission versus non-severe patients, depending on
  the model specification.
- **Temperature had a non-linear, U-shaped relationship** with admission
  risk — both very low and very high temperatures were associated with
  higher admission probability. A linear temperature term would have missed
  this entirely.
- The model **discriminated well in a completely different hospital
  population** (AUC ~0.80), but its predicted probabilities were
  systematically too low for Hospital B's higher-risk population —
  a common finding when transporting risk models across settings with
  different baseline risk.
- **Intercept recalibration** — re-fitting only the model's baseline risk
  while keeping the relative weighting of predictors fixed — meaningfully
  improved calibration without needing to rebuild the model, cutting the
  Hosmer-Lemeshow test statistic by roughly half.

## Why this matters

This mirrors a common real-world problem for any prediction or scoring
model: a model that performs well where it was built doesn't automatically
perform well elsewhere. Testing a model on an independent population, and
having a lightweight recalibration strategy ready when it doesn't transfer
cleanly, is a practical, generalisable analytical skill — not specific to
clinical data.

## Repository Structure

```
admission-risk-model/
├── README.md
├── do-files/
│   └── 01_admission_model_clean.do   # full annotated analysis pathway
├── figures/                          # exported plots (ROC, calibration, margins)
└── data/
    └── README.md                     # variable dictionary (data not redistributed)
```

## Notes

This is a cleaned, annotated version of the original analysis, prepared for
portfolio purposes. It reflects the final analytical pathway rather than
the full exploratory working log.
