---
name: milystudio-edit-lottie
description: Create, import, edit, and verify Lottie in MilyStudio. Use for Bodymovin JSON, Skottie rendering, vector animation, logo motion, or text-to-lottie workflows.
---

# milystudio-edit-lottie

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Read the current Lottie JSON and controls before changing anything.
2. Use the text-to-lottie skill for new art-directed animation; preserve supported Skottie features.
3. Import or update the asset, expose editable controls, and render a preview.
4. Validate JSON, duration, frame rate, transparency, slots, and Skottie playback.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
