# Data

Raw patient-level data are **not included** in this repository. Both
datasets used in this project were de-identified teaching datasets and are
not mine to redistribute.

## Variable dictionary

| Variable | Type | Description |
|---|---|---|
| `age` | continuous | Patient age in years |
| `pulse` | continuous | Heart rate (bpm) |
| `temp` | continuous | Body temperature (°F) |
| `sex` | binary | Patient sex |
| `severe` | binary | Triage severity classification |
| `admit` | binary | Outcome: admitted to hospital (1) vs. not (0) |
| `hospital` | identifier | Hospital A (development, n=10,452) or Hospital B (external validation, n=2,012) |

## Cohorts

- **Hospital A:** development cohort. Admission rate 15.4%.
- **Hospital B:** external validation cohort, independent patient
  population. Admission rate 21.5%.
