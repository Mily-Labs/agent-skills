---
name: milystudio-build-transitions
description: Design and apply MilyStudio transitions with controlled timing and handles. Use for cuts requiring dissolves, wipes, motion transitions, audio crossfades, or custom transition parameters.
---

# milystudio-build-transitions

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect adjacent clip handles, pacing, motion direction, and audio continuity.
2. Select the simplest transition that supports the editorial intent.
3. Preview duration and parameters, then apply as one undoable action group.
4. Verify no black frames, handle overruns, audio clicks, or accidental duration changes.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
