# Homebrew tap

Official Homebrew distribution for [Code Agent Harness](https://github.com/alonsovndev/code-agent-harness), an open-source toolkit for consistent engineering workflows across Claude Code, Codex CLI, OpenCode, GitHub Copilot CLI and Antigravity.

## Install and configure

For macOS, Linux or WSL2 users with [Homebrew](https://brew.sh/) installed:

```bash
brew install alonsovndev/tap/code-agent-harness
cah version
cah setup
cah status
cah doctor
cah verify
```

Homebrew installs the actual CLI and packaged resources. **Run `cah setup` to configure your selected assistants** using the keyboard checklist. Install and authenticate those assistants separately, then restart them after setup.

Homebrew support is available from v0.2.0. Native Windows uses the [PowerShell installer](https://github.com/alonsovndev/code-agent-harness/blob/main/docs/windows.md).

If you previously installed from a GitHub release or development checkout, follow the [migration guide](https://github.com/alonsovndev/code-agent-harness/blob/main/docs/homebrew.md#migrate-from-a-standalone-installation) before setup. Do not mix installation channels.

## Upgrade

```bash
brew update
brew upgrade code-agent-harness
cah setup --managed
cah doctor
```

The refresh preserves the existing tool selection and reconciles configuration links. Use Homebrew, not `cah update`, to upgrade this distribution.

## Uninstall

```bash
cah uninstall --all
cah status
brew uninstall code-agent-harness
```

Remove managed configuration and resolve any backup-restoration warnings before uninstalling the formula. Vendor applications, credentials and unrelated skills are not removed.

## Help

- [Complete Homebrew guide](https://github.com/alonsovndev/code-agent-harness/blob/main/docs/homebrew.md)
- [Troubleshooting](https://github.com/alonsovndev/code-agent-harness/blob/main/docs/troubleshooting.md)
- [Latest release](https://github.com/alonsovndev/code-agent-harness/releases/latest)
- [Report an issue](https://github.com/alonsovndev/code-agent-harness/issues)

## Maintainer workflow

The main project's release workflow generates a formula pinned to the exact release archive SHA-256 and opens a review PR in this tap. Review the version, download URL and digest before merging; there is no automatic merge. See the [release guide](https://github.com/alonsovndev/code-agent-harness/blob/main/docs/releasing.md#publish-the-homebrew-formula).

The formula installs the CLI and resources only; user configuration changes require explicit setup. The first Homebrew release, v0.2.0, passed package CI and a maintainer's real-Mac installation and migration test.
