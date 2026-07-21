---
name: milystudio-review-quality
description: Perform independent technical, editorial, audio, caption, and visual quality control for MilyStudio. Use before delivery, release, or approval.
---

# milystudio-review-quality

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Review the locked source revision, delivery specification, and render report.
2. Inspect the complete output and sample decoded frames, audio, captions, and metadata.
3. Classify findings by severity with exact timecode and evidence; do not silently repair them.
4. Return pass, pass with conditions, or blocked, plus reproducible remediation steps.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
