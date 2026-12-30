# Nudge

<a href="https://github.com/drylikov/Nudge/actions/workflows/ci.yml"><img src="https://github.com/drylikov/Nudge/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
<a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT"></a>
<a href="Scripts/nudge_assets.sh"><img src="https://img.shields.io/badge/Platform-macOS-000000?logo=apple&logoColor=white" alt="Platform: macOS"></a>

Configuration profiles, JSON rules, and helper scripts for [Nudge](https://github.com/macadmins/nudge) — a tool for encouraging the installation of macOS security updates.

## Structure

- **`Assets/`** — Placeholder directory for image assets (`.gitkeep`).
- **`Configs/`** — Ready-to-use Nudge configuration files:
  - `Nudge - Configuration.mobileconfig` — MDM configuration profile pointing Nudge to the JSON rules URL.
  - `nudge.json` — Primary rules configuration (`requiredMinimumOSVersion`: `13.4.2`).
  - `nudge-ext.json` — Extended rules configuration (`requiredMinimumOSVersion`: `13.4`).
- **`Scripts/`** — `nudge_assets.sh`: downloads light/dark icons into `/Users/Shared/nudge`.

## Usage

Run the asset script on macOS to prepare icon files:

```bash
bash Scripts/nudge_assets.sh
```

> **Note:** `Configs/nudge.json`, `Configs/nudge-ext.json`, `Configs/Nudge - Configuration.mobileconfig`, and `Scripts/nudge_assets.sh` currently reference upstream Vercel URLs, branding text, and a `2024-01-04` target date — update them for your own environment before deploying via MDM.

## License

[MIT](./LICENSE) © [Denis Rylikov](https://github.com/drylikov)
