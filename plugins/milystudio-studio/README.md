# MilyStudio Creator Stack

This plugin adds 29 MilyStudio workflow skills and two verified Codex agent collections.

## Agent installation

Installing a Codex plugin discovers its skills but does not copy custom TOML agents into the active Codex agent directory. After installing the marketplace, ask Codex:

```text
Install the MilyStudio studio agent collection safely.
```

The installer performs a dry run first. The `studio` collection adds 11 production roles. The `full` collection installs the complete sanitized 191-agent swarm and its pinned Hermes reference package.

The installer verifies every file hash, reports collisions, backs up only replaced files, writes atomically, and never prunes unrelated agents.

## Licensing

The plugin contains MilyStudio workflow instructions and a snapshot of the public `Mily-Labs/codex-agents` catalog pinned to commit `4ac79295b436728b6d731e65f437fcae12dcda71`. Upstream provenance remains in the bundled third-party notices. No model weights, voice models, or private chat traces are included.
