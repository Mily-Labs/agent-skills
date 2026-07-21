---
name: milystudio-animate-keyframes
description: Animate transforms, opacity, masks, text, audio, and effect parameters with MilyStudio keyframes. Use for motion, reveals, reframing, emphasis, or parameter automation.
---

# milystudio-animate-keyframes

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Inspect property type, clip duration, timebase, existing keyframes, and interpolation support.
2. Define exact values and tick positions with restrained easing.
3. Preview the keyframe diff and apply it without overwriting unrelated animation.
4. Review boundary values, continuity, overshoot, and rendered motion.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
