---
name: milystudio-edit-photo-graphics
description: Prepare still images and graphics for MilyStudio timelines. Use for crop, resize, cleanup, compositing, background separation, color adjustment, and layout.
---

# milystudio-edit-photo-graphics

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect resolution, alpha, color profile, intended duration, and delivery size.
2. Perform non-destructive edits with permissively licensed tools; do not use excluded AGPL image code.
3. Import the derived asset with source linkage and transformation metadata.
4. Verify scaling, alpha edges, color, safe area, sharpness, and timeline performance.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
