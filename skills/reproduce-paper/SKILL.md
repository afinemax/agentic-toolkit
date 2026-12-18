---
name: reproduce-paper
description: Recreate a specific published figure, table, numerical result, or calculation from a paper and quantify agreement with the original, including discrepancies due to missing methodological details.
---

# Reproduce a published result

## 1. Fix the target

- Identify the paper version, figure panel, table entry, or equation and the exact quantity being compared.
- Check the paper, supplements, errata, and released code or data for the relevant version.
- Distinguish rerunning the authors' pipeline from an independent implementation. State which inputs and code are shared.
- Define a comparison metric and tolerance before tuning parameters. Base them on reported precision, stochastic variation, numerical error, or digitization limits.

## 2. Reconstruct the method

- Map the published notation to inputs and operations. Trace important choices to a specific equation, section, file, or data release.
- Check units, coordinate frames, logarithm bases, normalization, bin edges, masks, and weighting. Include post-processing applied only to the published figure.
- Separate documented settings, derived values, and assumptions. When sources conflict, identify the difference and test plausible interpretations where practical.
- Label digitized points and synthetic substitutes. Neither recovers the original raw measurements.

## 3. Recompute

- Verify a simple limit, intermediate value, or small subset before scaling up. Save enough intermediate results to locate the first disagreement.
- Use the original settings for the baseline. Keep exploratory changes separate and disclose any parameter fitted to the target.
- For stochastic results, compare distributions or summary statistics with sampling uncertainty. Check whether the number of realizations is adequate.

## 4. Compare and report

- Align coordinates and definitions before comparing. Show residuals or a compact table of published values, computed values, differences, and tolerances.
- Use absolute discrepancies near zero. For correlated points, account for covariance when assessing overall agreement.
- Identify what agrees, what differs, and what could not be tested. Visual similarity alone cannot establish quantitative agreement.
- Report the exact run command, input versions, assumptions, and remaining blockers. Explain whether discrepancies affect the published conclusion.
