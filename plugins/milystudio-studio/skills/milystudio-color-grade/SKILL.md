---
name: milystudio-color-grade
description: Correct, match, and grade footage in MilyStudio with scopes. Use for exposure, white balance, shot matching, LUTs, curves, secondary correction, and final look.
---

# milystudio-color-grade

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect source color metadata, transforms, scopes, display target, and reference frames.
2. Normalize and balance shots before applying a creative look.
3. Apply corrections as reversible parameters and group matching decisions coherently.
4. Review scopes, skin tones, clipping, shot continuity, legal range, and export transform.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
