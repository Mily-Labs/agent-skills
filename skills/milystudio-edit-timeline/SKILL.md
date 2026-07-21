---
name: milystudio-edit-timeline
description: Perform precise, non-destructive MilyStudio timeline editing. Use for assemblies, rough cuts, fine cuts, trims, ripple edits, inserts, overwrites, sync, and picture lock.
---

# milystudio-edit-timeline

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect sequence timebase, tracks, locked items, revision, markers, and requested story outcome.
2. Plan edit actions with exact clip IDs and integer ticks; preview the diff.
3. Apply one coherent undo group and stop on revision conflict.
4. Review continuity, sync, gaps, handles, duration, and the new revision.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
