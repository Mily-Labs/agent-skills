---
name: milystudio-create-subtitles
description: Author, time, style, import, export, and validate subtitles in MilyStudio. Use for SRT, VTT, ASS, burned-in captions, or editable caption tracks.
---

# milystudio-create-subtitles

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Start from a verified transcript or inspect the supplied subtitle file.
2. Apply reading-speed, line-length, shot-change, punctuation, and speaker rules.
3. Create or revise caption cues as typed actions and preserve source timing evidence.
4. Check overlaps, gaps, line breaks, safe area, spelling, and export format.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
