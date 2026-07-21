---
name: milystudio-transcribe-media
description: Transcribe and align speech in MilyStudio with local engines. Use for transcripts, word timing, diarization, searchable dialogue, or subtitle preparation.
---

# milystudio-transcribe-media

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect audio quality, languages, speakers, duration, and available local engines.
2. Choose model, language, diarization, and alignment settings without sending media to a cloud by default.
3. Run a cancellable transcription job and retain engine/version metadata.
4. Review low-confidence regions, speaker changes, word timing, and source sync.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
