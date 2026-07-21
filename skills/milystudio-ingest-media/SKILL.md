---
name: milystudio-ingest-media
description: Import, inspect, conform, relink, and proxy media in MilyStudio. Use when adding video, audio, images, captions, camera cards, or offline assets to a project.
---

# milystudio-ingest-media

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inventory files, hashes, codecs, frame rates, sample rates, color metadata, and timecode.
2. Choose link or consolidate and define proxy/conform policy before import.
3. Dry-run the import, then submit typed media actions and background jobs.
4. Verify duration, sync, proxy mapping, warnings, and project revision.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
