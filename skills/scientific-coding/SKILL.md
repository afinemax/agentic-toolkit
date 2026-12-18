---
name: scientific-coding
description: Implement, debug, and validate scientific models, simulations, and numerical methods when correctness depends on equations, units, scientific assumptions, or numerical precision.
---

# Scientific coding

## 1. Investigate

- Inspect the relevant code and identify the scientific result it should produce.
- Identify the underlying mathematical and scientific assumptions.
- Determine whether existing code can be reused or simplified.
- Identify uncertainties rather than guessing.

## 2. Plan

- Identify the smallest change that satisfies the request.
- Define how correctness will be verified.
- If the request doesn't already authorize it, seek approval before changing scientific assumptions or public interfaces, introducing significant dependencies, or making other consequential design decisions.

## 3. Implement

- Prefer simple, explicit, readable Python.
- Implement one logical change at a time.
- Avoid unnecessary abstractions, classes, wrappers, dependencies, and configuration files.
- Remove obsolete code made redundant by the current change.
- Use meaningful variable names and consistent mathematical notation.
- Write comments that explain why, not what.
- Do not refactor unrelated code.
- Do not modify README.md without explicit permission.
- Do not create unnecessary documentation files.
- Do not commit or push without permission.

## 4. Validate

- Preserve units, conventions, normalization, and numerical precision.
- Never silently change scientific assumptions or default parameters.
- Check boundary conditions and limiting cases.
- Validate against analytical solutions, simulations, or independent implementations where possible.
- Check for numerical instability and potential failure modes.
- Verify that existing functionality remains intact.
- Do not weaken tests to make an implementation pass.
- Distinguish verified results from untested assumptions.
- Never claim correctness solely because the code executes.

## 5. Review

Inspect the final diff for unnecessary changes, unclear scientific assumptions, and gaps in the evidence for correctness.

Do not expand the scope to address unrelated issues. Report them separately.

## 6. Report

Briefly explain what changed, which files were modified, and why the scientific and implementation choices matter. Report tests performed, their results, and remaining uncertainties.
