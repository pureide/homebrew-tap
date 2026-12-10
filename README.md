# PureIDE Homebrew Tap

Official Homebrew tap for **`pide`** / **`pureide`** (`v1.1.0`), the zero-dependency native terminal connector and local IDE integration bridge maintained by the **PureIDE Cloud Infrastructure & Developer Ecosystem Team**.

## Installation

### macOS & Linux (Homebrew)

```sh
brew install pureide/tap/pide
# or:
brew install pureide/tap/pureide
```

### Windows Native (PowerShell — No WSL Required)

```powershell
irm https://pureide.com/pide.ps1 | iex
```

### Universal POSIX One-Liner (macOS / Linux / Windows WSL)

```sh
curl -fsSL https://pureide.com/pide | sh
```

## Quick Start

1. Open your terminal (iTerm2, macOS Terminal, Ghostty, Windows Terminal, or the built-in terminal inside **VS Code / Cursor / JetBrains IDEs** via ``Ctrl+` ``).
2. Run:
   ```sh
   pide
   ```
3. Paste the single-use 8-character authorization code generated at `https://pureide.com/console?cli_auth=1` (zero password typing in terminal; configurable 30-day trusted device or 24-hour temporary session with 7-day idle auto-expiry and 1-click remote revocation from Console).

## Commands

| Command | Description |
| :--- | :--- |
| `pide` | Launch interactive helper dashboard (press Enter for persistent cloud AI coding session) |
| `pide ai` | Connect directly to persistent cloud AI coding conversation (`Ctrl+]` detaches cleanly) |
| `pide sh` | Connect directly to persistent cloud command-line shell (`git`, `npm`, `pytest`, `cargo`) |
| `pide ide` | Detect local IDEs (`VS Code`, `Cursor`, `JetBrains`) and start AI-assisted workflow setup |
| `pide use [workspace]` | Switch between workspaces under your account in ~0.2s without re-authenticating |
| `pide status` | Inspect live compute balance, dedicated seat status, session validity, and edge gateway RTT |
| `pide upload <path>` | Upload a local file or directory archive directly into your cloud workspace |
| `pide vault` | Manage zero-knowledge `AES-256` workspace Code Vault (paid plans) |
| `pide stop` | Release running cloud processes immediately and pause active duration metering |
| `pide logout` | Sign out and remove `~/.pureide/session.json` (`0600`) |

## Security Architecture

- **Zero third-party npm packages**: 100% Node.js standard library (`node:tls`, `node:https`, `node:crypto`), eliminating third-party dependency supply-chain risks.
- **Zero password entry in terminal**: Device authorization uses 90-second single-use 8-character pairing codes with `0600` local session permissions, 7-day sliding idle expiration, and instant remote revocation from `https://pureide.com/console`.
