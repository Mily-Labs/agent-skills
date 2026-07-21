---
name: milystudio-mix-audio
description: Mix dialogue, music, ambience, and effects in MilyStudio. Use for level balancing, automation, panning, bus processing, and loudness delivery.
---

# milystudio-mix-audio

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect track roles, sample rates, peaks, loudness, routing, and delivery target.
2. Set dialogue reference level, then balance music, ambience, and effects.
3. Apply automation and processing non-destructively with headroom.
4. Measure loudness and true peak, monitor transitions, and produce a mix report.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
