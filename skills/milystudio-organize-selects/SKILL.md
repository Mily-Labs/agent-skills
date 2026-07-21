---
name: milystudio-organize-selects
description: Organize MilyStudio media into bins, metadata, markers, ratings, stringouts, and selects sequences. Use for assistant-editor preparation and footage review.
---

# milystudio-organize-selects

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect available media and the existing bin and marker structure.
2. Define a minimal naming, rating, keyword, and selects convention.
3. Apply metadata and create selects without modifying original media.
4. Verify every selected range resolves to a source asset and timecode.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
