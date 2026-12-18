---
name: scientific-coding
description: Implement, modify, and validate scientific research code while prioritizing minimal changes, readability, scientific correctness, and human understanding. Use when developing, debugging, refactoring, or extending research software.
---

# Scientific coding

Accelerate research while maintaining human understanding, scientific correctness, and a small, readable codebase.

## 1. Investigate

- Inspect the relevant code before editing.
- Understand the existing implementation and its purpose.
- Identify the underlying mathematical and scientific assumptions.
- Determine whether existing code can be reused or simplified.
- Identify uncertainties rather than guessing.

## 2. Plan

- Propose the smallest change that satisfies the request.
- Identify which files and functions need modification.
- Explain important implementation decisions.
- Define how correctness will be verified.
- For nontrivial changes, wait for human approval before implementing.

## 3. Implement

- Prefer simple, explicit, readable Python.
- Implement one logical change at a time.
- Minimize changes to existing code.
- Prefer modifying existing functionality over adding new functionality.
- Avoid unnecessary abstractions, classes, wrappers, dependencies, and configuration files.
- Remove obsolete code made redundant by the current change.
- Use meaningful variable names and consistent mathematical notation.
- Write comments that explain why, not what.
- Do not refactor unrelated code.
- Do not modify README.md without explicit permission.
- Do not create unnecessary documentation files.
- Ask before introducing dependencies or changing public interfaces.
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

Inspect the final diff and ask:

- Is every change necessary?
- Could the implementation be simpler?
- Is there unnecessary or duplicated code?
- Are the scientific assumptions correct and explicit?
- Is there sufficient evidence of correctness?
- Can a human understand and maintain the implementation?

Do not expand the scope to address unrelated issues. Report them separately.

## 6. Report

Provide a concise summary of:

- What changed and why.
- Files modified.
- Important scientific and implementation decisions.
- Tests performed and their results.
- Remaining uncertainties or concerns.

Do not generate lengthy reports unless requested.

## Guiding principle

Delegate implementation, not understanding. Delegate repetitive work, not scientific judgment.

The human should understand and be able to maintain all code produced.
