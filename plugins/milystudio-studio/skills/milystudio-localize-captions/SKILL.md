---
name: milystudio-localize-captions
description: Translate and adapt MilyStudio captions while preserving meaning, terminology, timing, and reading speed. Use for multilingual subtitles and localized on-screen text.
---

# milystudio-localize-captions

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Identify source and target locales, glossary, tone, names, and delivery format.
2. Translate by semantic unit, then adapt length to the available cue duration.
3. Preserve cue IDs and timing unless a retime is explicitly justified.
4. Back-check meaning, terminology, numerals, line breaks, overlaps, and reading speed.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
