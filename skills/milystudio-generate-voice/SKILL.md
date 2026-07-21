---
name: milystudio-generate-voice
description: Generate authorized voice tracks through a configured MilyStudio provider. Use for TTS, voice design, narration, or permitted voice cloning.
---

# milystudio-generate-voice

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Confirm provider availability, code/model license, intended use, and authorization for any reference voice.
2. Record text, locale, voice identity, model revision, parameters, and consent evidence.
3. Submit generation as a cancellable job; never auto-download a restricted model.
4. Check intelligibility, pronunciation, artifacts, duration, provenance, and timeline placement.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
