# FamilyOS

FamilyOS is a self-hosted family organizer: calendar, tasks and shopping, chores, kitchen, household records, a board, wall displays, notifications, and an optional AI assistant. It runs entirely in this app; nothing leaves your home unless you set it up. Its guide is at <https://github.com/onurceri/family-os/tree/main/docs/guide>.

## Installation

1. Install and start the app.
2. Set **Address** (`base_url`) to the address you will open FamilyOS at, for example `http://192.168.1.20:3000` (your Home Assistant's IP address and port 3000) or an `https://` address if you put FamilyOS behind a reverse proxy. Links FamilyOS writes (the setup link, notifications) use it. The default `http://homeassistant.local:3000` works only if that name resolves on your network. Restart the app after changing it.
3. Open the app's **Log** tab. FamilyOS prints a setup link with a one-time code, like `http://192.168.1.20:3000/setup?code=...`. Open it and create the first member. If the link is not there yet, wait a few seconds and look again.
4. Open FamilyOS with **Open Web UI**, or at the address you set.

FamilyOS serves at the root of its own port (3000), so it has no Home Assistant sidebar entry (no ingress).

## Options

| Option | What it does |
|---|---|
| `base_url` | The address you open FamilyOS at, with `http://` or `https://`. Required. Example: `http://192.168.1.20:3000`. |
| `trusted_origins` | Other addresses you also open FamilyOS at, separated by commas, for example `https://family.example.com`. Optional. |
| `log_level` | `trace`, `debug`, `info`, `warn` or `error`. Optional, default `info`. |

The time zone comes from Home Assistant.

## HTTPS and phones

Installing FamilyOS on a phone as an app needs HTTPS. See [HTTPS and phones](https://github.com/onurceri/family-os/blob/main/docs/guide/https.md) for how to set it up, then set **Address** to the https address.

## Connect Home Assistant

- The Home Assistant integration, <https://github.com/onurceri/familyos-homeassistant>, shows your FamilyOS calendars, tasks and more inside Home Assistant.
- The FamilyOS Home Assistant extension (Settings in FamilyOS, Family, Extensions) lets FamilyOS read and use your Home Assistant. See [Home Assistant](https://github.com/onurceri/family-os/blob/main/docs/guide/home-assistant.md) in the guide.

When FamilyOS connects to Home Assistant, enter Home Assistant's IP address, for example `http://192.168.1.20:8123`; `localhost` and `.local` names do not work from inside the app.

## Backups

- Home Assistant backups are cold: the app stops while it is backed up, so the database is always consistent. FamilyOS's own `backups` folder is left out, so the same data is not stored twice.
- FamilyOS's own backups (Settings in FamilyOS, Backups) keep working and are stored in the app's data folder. Copy them elsewhere, or set a backup target, to survive losing this machine.

## Known limitations

- Only the `aarch64` and `amd64` architectures are published.
- The app asks for no extra privileges, host network or mounts.

## Support

Report problems at <https://github.com/onurceri/family-os/issues> for FamilyOS itself, or <https://github.com/onurceri/familyos-ha-apps/issues> for this packaging. FamilyOS is licensed under the AGPL-3.0.
