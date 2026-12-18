---
name: software-engineering
description: Improve software architecture, maintainability, testing, reliability, and performance. Use for general feature work, refactoring, and debugging. Prefer scientific-coding when the main task is implementing or correcting a scientific model or numerical method.
---

# Software engineering

## 1. Design and readability

- Inspect Git status before editing and preserve existing uncommitted changes.
- Follow project conventions and make the smallest change that solves the problem.
- Reuse or simplify existing code. Remove obsolete code made redundant by the change and leave unrelated code alone.
- Prefer focused functions unless persistent state or object behaviour warrants a class.
- Separate computation, visualization, configuration, and I/O where practical.
- Introduce abstractions only when they clarify the current implementation. Prefer established libraries for complex functionality and avoid new dependencies for trivial tasks.
- Use meaningful names and preserve established mathematical notation in scientific code.
- Use type hints where they clarify interfaces. Document nontrivial assumptions, inputs, outputs, and units. Explain the reasoning behind surprising choices.

## 2. Unit testing

Use the project's existing testing framework. Prefer `pytest` for new Python test suites.

- Test observable behaviour with small, deterministic inputs. Include typical inputs, boundary conditions, and relevant invalid inputs.
- Establish expected results independently of the implementation. Avoid calculating them with the same algorithm under test.
- Keep tests independent, fast, and reproducible. Use descriptive names and parameterize repeated cases where helpful.
- Avoid excessive mocking and unnecessary test infrastructure.
- Add regression tests for confirmed bugs. Where practical, demonstrate that the test fails before applying the fix and passes afterward.

### Scientific unit tests

Start with the simplest scientifically meaningful cases. Choose checks suited to the calculation.

- Use constant functions, zero inputs, single-element arrays, or small arrays with hand-calculated results.
- Compare against analytical solutions, known identities, symmetries, conservation laws, or limiting cases.
- Check probability normalization, physical units, and dimensional consistency.
- Inject known signals or parameters and check their recovery.
- Justify absolute and relative tolerances for floating-point comparisons.
- For stochastic algorithms, use statistically justified acceptance criteria and fixed random seeds where appropriate.

## 3. Integration and regression testing

- Run relevant existing tests before and after modifications.
- Test interactions where failures are plausible. Verify file formats, array shapes, units, and interfaces with small representative datasets before processing full datasets.
- Preserve previously verified scientific results unless changes are intentional.
- Do not weaken or remove tests to make an implementation pass.
- Passing tests establish behaviour only for the tested cases. Use the `scientific-review` skill when the task calls for an independent assessment of scientific validity.

## 4. Error handling and reproducibility

- Validate inputs at meaningful interface boundaries. Explain which assumption failed and distinguish recoverable failures from errors that invalidate results.
- Catch specific exceptions where possible. Never silently swallow errors or replace missing or invalid scientific data.
- Use the existing project environment. Record the dependencies, versions, parameters, and random seeds needed to regenerate results.
- Avoid hardcoded machine-specific paths. Preserve original inputs and do not silently overwrite important outputs.

## 5. Performance

- Profile representative workloads to identify bottlenecks and measure runtime and memory usage before optimizing.
- Prioritize algorithmic improvements and eliminate repeated computation, redundant I/O, and large unnecessary allocations.
- Use vectorization where it improves performance without compromising readability. Introduce parallelization only when justified.
- Repeat measurements on the same workload and verify that optimizations preserve numerical and scientific results.

## 6. Review and communication

- Review the final diff for unintended changes, unrelated formatting, and gaps in test coverage. Check that the change satisfies the request.
- Do not commit, push, or perform destructive Git operations without permission. Never commit credentials, secrets, or sensitive data.
- Briefly explain consequential decisions and identify modified files. Report tests actually run, results, failures, untested behaviour, and remaining concerns.
- Do not create unnecessary reports or Markdown files.
