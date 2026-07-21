---
name: milystudio-record-screen-camera
description: Record screen, camera, microphone, and system audio for MilyStudio. Use for tutorials, presentations, podcasts, interviews, and creator capture.
---

# milystudio-record-screen-camera

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Enumerate devices, permissions, formats, frame rate, sample rate, and storage capacity.
2. Configure sources and perform a short sync, level, and dropped-frame test.
3. Record to a recoverable container and write incremental metadata.
4. Verify duration, sync, audio channels, dropped frames, file integrity, and project import.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
