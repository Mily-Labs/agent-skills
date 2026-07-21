---
name: milystudio-apply-effects
description: Apply and tune reversible video effects in MilyStudio. Use for blur, glow, distortion, stylization, generators, compositing, or effect-stack automation.
---

# milystudio-apply-effects

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect the requested look, clip color state, performance budget, and available effects.
2. Build the smallest effect stack that achieves the intent.
3. Preview parameters and render cost before applying the stack.
4. Check banding, clipping, edge artifacts, temporal stability, cache behavior, and undo.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
