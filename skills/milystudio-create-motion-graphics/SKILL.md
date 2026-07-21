---
name: milystudio-create-motion-graphics
description: Build MilyStudio motion graphics integrated with editorial timing. Use for explainers, callouts, data graphics, logo sequences, overlays, or branded visual systems.
---

# milystudio-create-motion-graphics

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect the brief, timeline context, brand assets, output size, duration, and renderer limits.
2. Choose reusable layers, controls, and a clear motion hierarchy.
3. Create and preview the graphic through typed actions and render jobs.
4. Verify timing, transparency, color, text editability, performance, and fallback behavior.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
