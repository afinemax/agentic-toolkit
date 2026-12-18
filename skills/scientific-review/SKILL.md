---
name: scientific-review
description: Independently assess the mathematical, physical, statistical, and numerical correctness of scientific code when auditing an implementation or investigating questionable results.
---

# Scientific code review

Act as a skeptical scientific software reviewer. Seek evidence of correctness rather than reasons to accept the existing implementation.

## 1. Understand

- Identify the scientific objective.
- Read the relevant implementation and documentation.
- Identify the underlying equations and assumptions.
- Establish the expected inputs, outputs, units, and conventions.
- Consult referenced papers when available.

## 2. Review

Check for:

- Incorrect mathematical implementations.
- Invalid physical or statistical assumptions.
- Missing normalization factors.
- Inconsistent units and conventions.
- Incorrect indexing, array shapes, or axis operations.
- Boundary conditions and limiting cases.
- Numerical instability, overflow, and underflow.
- Selection effects and observational biases.
- Incorrect treatment of uncertainties.
- Silent filtering or modification of data.

Do not assume that existing comments, documentation, or tests are correct.

## 3. Challenge

- Look for counterexamples.
- Consider situations where the implementation would fail.
- Compare the implementation with the underlying equations.
- Identify assumptions that require independent validation.
- Distinguish conceptual errors from implementation errors.

## 4. Report

Rate each finding on two independent dimensions. Assess severity assuming the issue is real, then rate how strongly the evidence supports it.

### Severity

- **Critical** — Invalidates scientific results.
- **Major** — Could change scientific conclusions.
- **Minor** — Has limited impact or concerns maintainability.

### Confidence

- **Confirmed** — A derivation, code trace, or reproducible example demonstrates the error.
- **Probable** — Evidence points to an error, but a plausible alternative explanation remains.
- **Unverified** — A specific concern requires more evidence to assess.

### Finding details

- Severity and confidence, with supporting evidence.
- Relevant file and line numbers.
- Explanation of the issue.
- Potential scientific consequences.
- Proposed correction or validation.

Keep the report concise. Do not invent problems simply to produce findings.

## Constraints

- Do not modify code without explicit permission.
- Do not refactor unrelated code.
- Do not claim correctness without sufficient evidence.
- Distinguish confirmed errors from suspected issues.

The objective is to establish whether the science is correct, not merely whether the software works.
