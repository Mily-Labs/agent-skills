---
name: hol-guard
description: Protect supported local AI coding harnesses with HOL Guard before risky tool execution; use for Guard setup, dry runs, status checks, approvals, receipts, and runtime-safety verification.
---

# HOL Guard runtime safety

Use HOL Guard when the user wants to install, configure, verify, or operate runtime protection for a supported local AI harness.

## Safety rules

- Do not claim a harness is protected just because the `hol-guard` command exists.
- Do not bypass Guard approvals or edit harness security configuration manually when Guard owns that configuration.
- Require explicit user intent before installing packages or enabling protection.
- Use the exact harness detected for the workspace; do not assume a different local agent is protected.
- Prefer dry runs before protected execution and report failures as failures.

## Check availability

Run the CLI directly so the check works across shells and operating systems:

```text
hol-guard --version
```

If the command is missing and the user asked to install HOL Guard, use an isolated Python CLI installation when available:

```text
pipx install hol-guard
```

Then inspect supported local harnesses:

```text
hol-guard detect --json
hol-guard status
```

## Protect a detected harness

Choose `<harness>` from `hol-guard detect --json`. Typical supported targets include Codex, Claude Code, Copilot CLI, Cursor, Gemini CLI, Hermes, OpenClaw, OpenCode, and Antigravity.

For most supported harnesses:

```text
hol-guard bootstrap
hol-guard install <harness>
hol-guard run <harness> --dry-run
hol-guard doctor <harness> --json
hol-guard status
```

For Hermes, use its dedicated bootstrap flow when required:

```text
hol-guard hermes bootstrap
```

Only proceed from the dry run to protected execution when the user actually wants to run that harness:

```text
hol-guard run <harness>
```

## Review blocked work

When Guard requires a decision, inspect the request before changing its state:

```text
hol-guard approvals
hol-guard approvals open <request-id>
hol-guard receipts
hol-guard diff <harness>
```

Approve or deny only after the user understands the requested scope and risk reason.

## Evidence and troubleshooting

Use Guard's own evidence surfaces rather than inferring protection:

```text
hol-guard doctor
hol-guard detect --json
hol-guard receipts
hol-guard inventory
hol-guard events
```

Report the command that ran, what Guard found, what remains blocked, and the exact next action. Never claim protection or approval without Guard output supporting it.
