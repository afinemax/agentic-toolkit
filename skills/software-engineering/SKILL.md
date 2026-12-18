---
name: software-engineering
description: Apply software engineering best practices to maintain small, readable, reliable, and testable codebases. Use when implementing features, fixing bugs, refactoring, writing tests, or maintaining research software.
---

# Software engineering

Prioritize simplicity, correctness, readability, maintainability, and reproducibility.

## 1. Code design

- Follow KISS: keep implementations simple.
- Follow YAGNI: do not implement functionality that is not currently needed.
- Follow DRY where abstraction genuinely improves readability.
- Prefer explicit behaviour over implicit behaviour.
- Prefer functions over classes unless persistent state or object behaviour is needed.
- Keep functions focused on a single responsibility.
- Separate computation, visualization, configuration, and I/O where practical.
- Avoid unnecessary abstraction, inheritance, wrappers, and design patterns.
- Prefer established libraries over reinventing complex functionality.
- Avoid introducing dependencies for trivial functionality.

## 2. Readability

- Write code for humans, not just machines.
- Use meaningful and consistent variable names.
- Preserve established mathematical notation in scientific code.
- Follow existing project conventions.
- Prefer straightforward control flow over clever one-liners.
- Use type hints where they clarify interfaces.
- Document nontrivial assumptions, inputs, outputs, and units.
- Comments should explain why, not restate what the code does.
- Avoid excessive comments, docstrings, and documentation.

## 3. Codebase size

- Make the smallest change that solves the problem.
- Reuse or simplify existing code before adding new code.
- Remove obsolete code made redundant by the current change.
- Avoid duplicate implementations and unnecessary files.
- Do not introduce abstractions for hypothetical future requirements.
- Do not refactor unrelated code.
- Prefer fewer moving parts over fewer lines of code.
- Never sacrifice readability merely to reduce line count.

## 4. Unit testing

Use the project's existing testing framework. Prefer `pytest` for new Python test suites.

- Test individual functions using small, deterministic inputs.
- Test observable behaviour rather than internal implementation details.
- Establish expected results independently of the implementation.
- Include typical inputs, boundary conditions, and relevant invalid inputs.
- Use descriptive test names.
- Keep tests independent, fast, and reproducible.
- Use parameterized tests for repeated cases where appropriate.
- Avoid excessive mocking and unnecessary test infrastructure.
- Add regression tests for confirmed bugs.
- Where practical, demonstrate that a regression test fails before applying the fix and passes afterward.

### Scientific unit tests

Start with the simplest scientifically meaningful cases.

Where applicable, test:

- Constant functions.
- Zero-valued inputs.
- Single-element arrays.
- Small arrays with hand-calculated results.
- Analytical solutions.
- Known mathematical identities.
- Symmetries and conservation laws.
- Probability normalization.
- Physical units and dimensional consistency.
- Boundary conditions and limiting cases.
- Known injected signals or parameters.

Use justified absolute and relative tolerances for floating-point comparisons.

For stochastic algorithms, use fixed random seeds where appropriate and statistically justified acceptance criteria.

Do not calculate expected results using the same algorithm being tested.

Passing a unit test establishes correctness for the tested case, not universal scientific correctness.

## 5. Integration and regression testing

- Test interactions between components where failures are plausible.
- Use small representative datasets before processing full datasets.
- Verify file formats, array shapes, units, and interfaces.
- Check that existing functionality remains intact.
- Preserve previously verified scientific results unless changes are intentional.
- Run relevant existing tests before and after modifications.
- Do not weaken or remove tests to make an implementation pass.
- Use the scientific-validation skill for more extensive scientific verification.

## 6. Error handling

- Fail explicitly when required assumptions are violated.
- Provide informative error messages.
- Do not silently swallow exceptions.
- Avoid broad exception handling unless justified.
- Do not silently replace missing or invalid scientific data.
- Validate inputs at meaningful interface boundaries.
- Avoid excessive defensive programming for unsupported scenarios.
- Distinguish recoverable failures from errors that invalidate results.

## 7. Performance

- Prioritize correctness before optimization.
- Measure runtime and memory usage before optimizing.
- Identify actual bottlenecks through profiling.
- Prefer efficient algorithms over low-level micro-optimizations.
- Avoid unnecessary computation, repeated I/O, and large memory allocations.
- Use vectorization where it improves performance without compromising readability.
- Introduce parallelization only when justified.
- Verify that optimizations preserve numerical and scientific results.

## 8. Reproducibility

- Use the existing project environment.
- Record necessary dependencies and versions.
- Avoid unnecessary dependencies.
- Make important parameters explicit.
- Control random seeds where appropriate.
- Avoid hardcoded machine-specific paths.
- Preserve original input data.
- Do not silently overwrite important outputs.
- Ensure results can be regenerated from documented inputs and code.

## 9. Version control

- Inspect the Git status before editing.
- Preserve existing uncommitted human changes.
- Implement one logical change at a time.
- Keep diffs small and focused.
- Avoid unrelated formatting changes.
- Review the final diff.
- Do not commit, push, or perform destructive Git operations without permission.
- Never commit credentials, secrets, or sensitive data.

## 10. Review and completion

Before completing a task, verify:

- Does the implementation satisfy the request?
- Is every meaningful change necessary?
- Could the implementation be simpler?
- Is the code understandable and maintainable?
- Have relevant tests been executed?
- Have scientific assumptions and existing behaviour been preserved?
- Are there unintended changes or remaining uncertainties?

## 11. Communication

- Be concise, direct, and technical.
- No banter, praise, filler, or unnecessary introductions.
- Explain consequential implementation decisions.
- Report files modified, tests executed, and test results.
- Identify failures, untested behaviour, and remaining concerns.
- Do not claim tests passed unless they were executed successfully.
- Do not create unnecessary reports or Markdown files.

## Guiding principles

- Simple before clever.
- Correct before fast.
- Explicit before implicit.
- Evidence before confidence.
- Measure before optimizing.
- Test before trusting.
- Understand before extending.

The human should be able to understand, maintain, test, and debug the code without relying on an AI agent.
