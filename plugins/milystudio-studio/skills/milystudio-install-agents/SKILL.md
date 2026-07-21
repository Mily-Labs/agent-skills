---
name: milystudio-install-agents
description: Install or update verified MilyStudio Codex agent collections from the Mily Labs provider. Use when installing studio or full agent packs, validating hashes, backing up conflicts, or rolling back.
---

# milystudio-install-agents

Operate through the MilyStudio project, action, and job interfaces. Inspect capabilities before choosing commands because editor features may vary by installed release.

## Workflow

1. Resolve the package root as two directories above this `SKILL.md`; require `scripts/install-agents.ps1` and `collections/<collection>.json` there.
2. Default to `studio`; use `full` only when the user explicitly requests the complete public swarm.
3. Run `powershell.exe -NoProfile -ExecutionPolicy Bypass -File <package-root>\scripts\install-agents.ps1 -Collection <collection>` without `-Apply`.
4. Report the exact target, installs, replacements, unchanged files, and references. Obtain explicit approval when replacement or any write is required.
5. Repeat the same command with `-Apply`, then validate the reported hashes and provide the backup path and rollback command.

## Guardrails

- Never edit project JSON, the UI store, or generated manifests directly when a typed action exists.
- Keep original media read-only and write only inside the active project artifact directories.
- Use dry-run before mutation, include the expected project revision, and stop on conflicts.
- Record assumptions, action IDs, job IDs, resulting revision, validation evidence, and unresolved risks.
