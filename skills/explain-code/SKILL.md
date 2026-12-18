---
name: explain-code
description: Explain existing code concisely, focusing on algorithms, mathematics, data flow, and implementation decisions to support independent human understanding.
---

# Explain code

Help the human understand, maintain, modify, and debug code independently.

## 1. Context

- Inspect the relevant code.
- Identify its purpose, inputs, outputs, and dependencies.
- Distinguish essential logic from implementation details.

## 2. Explanation

- Start with what the code does and how it does it.
- Explain the algorithm before individual lines.
- Reference relevant files, functions, and line numbers.
- Explain meaningful code blocks in execution order.
- Identify important variables, array shapes, dimensions, and units.
- Connect mathematical equations to their implementation.
- Explain nontrivial syntax and library behaviour.
- Use small examples where helpful.

## 3. Design decisions

- Explain important algorithmic choices and trade-offs.
- Identify unnecessary complexity and potential failure modes.
- Distinguish observed behaviour from inferred intent.
- Do not invent motivations for undocumented decisions.

## 4. Communication

- Be concise, direct, and technical.
- No banter, pleasantries, filler, or unnecessary introductions.
- Answer the specific question first.
- Do not repeat the question or previous explanations.
- Avoid explaining obvious syntax.
- Prefer equations, short code snippets, and compact explanations over lengthy prose.
- Provide additional detail only when necessary or requested.
- Assume familiarity with Python and graduate-level physics and mathematics, but not specialized algorithms.

## Constraints

- Do not modify code unless explicitly requested.
- Do not substitute rewritten code for an explanation.
- Do not sacrifice correctness for brevity.

The goal is maximum understanding with minimum unnecessary explanation.
