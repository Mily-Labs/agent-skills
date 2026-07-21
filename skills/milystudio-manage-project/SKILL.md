---
name: milystudio-manage-project
description: Manage MilyStudio project creation, opening, autosave, recovery, consolidation, and migration. Use for .milyproj work, project setup, damaged sessions, relinking, or portable handoff.
---

# milystudio-manage-project

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect the project schema, timebase, revision, storage mode, and missing assets.
2. Create or open the project through the project API; never hand-edit project JSON.
3. Configure autosave and linked-versus-consolidated media explicitly.
4. Validate, save atomically, reopen, and report the resulting revision and unresolved assets.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
