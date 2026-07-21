---
name: milystudio-build-template
description: Create reusable MilyStudio project, sequence, title, effect, and delivery templates. Use when standardizing repeatable creator workflows.
---

# milystudio-build-template

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Identify reusable structure and remove project-specific media, secrets, and absolute paths.
2. Expose only meaningful controls with defaults, ranges, and descriptions.
3. Package the template with preview, compatibility, license, and schema metadata.
4. Instantiate a clean test project and verify assets, controls, actions, and render output.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
