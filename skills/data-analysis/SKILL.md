---
name: data-analysis
description: Analyze observational, experimental, or simulated data to estimate quantities, investigate anomalies, quantify uncertainty, and interpret trends. Use when the question concerns what the data support.
---

# Scientific data analysis

## 1. Define the quantity

- Identify the population, observable, comparison, and independent unit of analysis.
- Establish what each row, axis, weight, flag, and uncertainty represents. Check units and conventions against metadata or the data producer.
- Distinguish exploratory patterns from tests of a prediction made before examining the data.

## 2. Audit the sample

- Preserve raw inputs. Check shapes, ranges, duplicates, missing values, sentinel values, upper limits, and quality flags.
- Verify join keys and expected multiplicities. Check which records were lost or duplicated.
- Track counts through consequential cuts. Compare retained and excluded populations for selection effects.
- Inspect anomalies in the original measurements and intermediate transformations before excluding them. Quantify sensitivity to any exclusions.

## 3. Estimate and diagnose

- Start with a transparent baseline. Inspect distributions and relationships before choosing a model.
- Match the likelihood or estimator to the measurement process, including censoring, unequal exposure, or truncation where relevant.
- Distinguish scatter in the population from uncertainty in the estimate. State what each interval represents and its level.
- Propagate covariance and shared calibration errors. For resampling, preserve the dependence structure, such as repeated measurements of one object or correlated time blocks.
- Inspect residuals and influential observations. Test whether plausible changes in binning, cuts, priors, or model assumptions change the conclusion.
- Account for multiple comparisons and data reuse when assessing significance. Use independent data or simulations to check discoveries where possible.

## 4. Interpret

- Report the effect size, units, uncertainty, sample size, and reference value. Explain the scientific significance relative to the relevant physical scale.
- Distinguish association from causal evidence and a weak constraint from evidence for a negligible effect.
- State the dominant limitation and which conclusions survive the sensitivity checks. Record the inputs, selections, and settings needed to reproduce the estimate.
