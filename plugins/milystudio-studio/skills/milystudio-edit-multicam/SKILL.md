---
name: milystudio-edit-multicam
description: Synchronize, build, and edit multicamera sequences in MilyStudio. Use for interviews, podcasts, concerts, events, or any multi-angle footage.
---

# milystudio-edit-multicam

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Group camera and audio sources by timecode, waveform, slate, or marker evidence.
2. Create the multicam source sequence and verify drift before cutting.
3. Perform angle changes as reversible edits while preserving master audio.
4. Review sync at the beginning, middle, and end and report unresolved drift.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
