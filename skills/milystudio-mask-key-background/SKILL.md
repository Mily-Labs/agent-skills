---
name: milystudio-mask-key-background
description: Create masks, chroma keys, mattes, and background separation in MilyStudio. Use for compositing, privacy masks, sky replacement, or subject isolation.
---

# milystudio-mask-key-background

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect edge complexity, motion, spill, noise, and background consistency.
2. Choose geometric mask, tracked mask, chroma key, or permissively licensed segmentation.
3. Refine edges, temporal stability, spill, and premultiplication non-destructively.
4. Review difficult frames, motion blur, hair, transparency, and export alpha.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
