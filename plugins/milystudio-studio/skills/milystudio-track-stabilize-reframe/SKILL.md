---
name: milystudio-track-stabilize-reframe
description: Track motion, stabilize footage, and reframe subjects in MilyStudio. Use for object tracking, attached graphics, shake reduction, and aspect-ratio adaptation.
---

# milystudio-track-stabilize-reframe

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect source resolution, motion, rolling shutter, occlusion, and target framing.
2. Choose tracking points or subject detection and define a stable reference.
3. Apply tracking data, stabilization, or reframing as reversible metadata.
4. Review drift, crop, edge exposure, motion blur, occlusion, and full-duration stability.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
