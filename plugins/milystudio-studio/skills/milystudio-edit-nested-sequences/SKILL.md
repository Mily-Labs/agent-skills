---
name: milystudio-edit-nested-sequences
description: Create and revise nested MilyStudio sequences while preserving dependencies. Use for reusable scenes, compound edits, episodes, graphics packages, or modular timelines.
---

# milystudio-edit-nested-sequences

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect parent-child dependencies and the revision consumed by each parent.
2. Choose nesting boundaries that preserve handles and audio continuity.
3. Create or update the child sequence through typed actions.
4. Validate parent duration changes, invalidated artifacts, and undo behavior.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
