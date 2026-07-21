---
name: milystudio-repair-audio
description: Repair and improve MilyStudio audio. Use for noise reduction, hum removal, clicks, dialogue isolation, de-essing, ducking, and loudness normalization.
---

# milystudio-repair-audio

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Diagnose the defect from the source and preserve an untreated reference.
2. Choose the least destructive repair chain and preview representative sections.
3. Apply processing as reversible effects or a versioned derived asset.
4. Compare before and after for artifacts, phase, intelligibility, ambience, and loudness.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
