---
name: milystudio-render-deliver
description: Render, package, checksum, and deliver MilyStudio outputs. Use for masters, platform encodes, image sequences, audio stems, captions, batches, and delivery reports.
---

# milystudio-render-deliver

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Confirm locked project revision, target specification, rights, output paths, and render device.
2. Validate the render graph and estimate storage before starting.
3. Run a cancellable typed export job using an approved profile, NVENC when available, and CPU fallback.
4. Decode-check outputs and report codec, duration, dimensions, loudness, checksum, warnings, and provenance.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
