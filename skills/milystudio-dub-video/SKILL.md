---
name: milystudio-dub-video
description: Plan and produce synchronized multilingual dubbing in MilyStudio. Use for translated dialogue, speaker-aware replacement, timing adaptation, and dub delivery.
---

# milystudio-dub-video

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Lock the source picture revision and inspect speakers, transcript, terminology, and target language.
2. Translate and adapt dialogue to timing before voice generation.
3. Generate authorized voices, align segments, mix stems, and retain provenance.
4. Review sync, speaker consistency, untranslated text, pronunciation, loudness, and invalidation state.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
