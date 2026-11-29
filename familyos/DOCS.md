# FamilyOS

FamilyOS is a self-hosted family organizer: calendar, tasks and shopping, chores, kitchen, household records, a board, wall displays, notifications, and an optional AI assistant. It runs entirely in this app; nothing leaves your home unless you set it up. Its guide is at <https://github.com/onurceri/family-os/tree/main/docs/guide>.

## Installation

1. Install the app, but do not start it yet.
2. In the **Configuration** tab, set **Address** (`base_url`) to the address you will open FamilyOS at, for example `http://192.168.1.20:3000` (your Home Assistant's IP address and port 3000) or an `https://` address if you put FamilyOS behind a reverse proxy. Links FamilyOS writes (the setup link, notifications) use it. The default `http://homeassistant.local:3000` works only if that name resolves on your network. Save.
3. Start the app, then open its **Log** tab. FamilyOS prints a setup link with a one-time code, like `http://192.168.1.20:3000/setup?code=...`. Open it and create the first member. If the link is not there yet, wait a few seconds and look again.
4. Open FamilyOS with **Open Web UI**, or at the address you set.

Sign-in works only at the **Address**, or at an address listed in `trusted_origins`. If the address in your browser is different, setup still works but sign-in is refused. Restart the app after changing either option.

FamilyOS serves at the root of its own port (3000), so it has no Home Assistant sidebar entry (no ingress). If you change the port under **Network**, change **Address** to match: **Open Web UI** follows the port, **Address** does not.

## Options

| Option | What it does |
|---|---|
| `base_url` | The address you open FamilyOS at, with `http://` or `https://`. Required. Example: `http://192.168.1.20:3000`. |
| `trusted_origins` | Other addresses you also open FamilyOS at, separated by commas, for example `https://family.example.com`. Optional. |
| `log_level` | `trace`, `debug`, `info`, `warn` or `error`. Optional, default `info`. |

FamilyOS does not read the container's time zone. You choose the family's time zone during setup (it starts from your browser's, or UTC) and change it later in FamilyOS under **Settings → Family → Language & region**.

## HTTPS and phones

Installing FamilyOS on a phone as an app needs HTTPS. See [HTTPS and phones](https://github.com/onurceri/family-os/blob/main/docs/guide/https.md) for how to set it up, then set **Address** to the https address.

## Connect Home Assistant

- The Home Assistant integration, <https://github.com/onurceri/familyos-homeassistant>, shows your FamilyOS calendars, tasks and more inside Home Assistant.
- The FamilyOS Home Assistant extension (Settings in FamilyOS, Family, Extensions) lets FamilyOS read and use your Home Assistant. See [Home Assistant](https://github.com/onurceri/family-os/blob/main/docs/guide/home-assistant.md) in the guide.
- For the extension, enter `http://homeassistant:8123` as the address. Home Assistant's IP address, for example `http://192.168.1.20:8123`, also works; `localhost` and `.local` names do not work from inside the app.
- For the integration, Home Assistant reaches this app at `http://4a24c910-familyos:3000` if you added the repository with the button or the exact URL above; otherwise use Home Assistant's IP address with port 3000 (for example `http://192.168.1.20:3000`).

## Backups

- Home Assistant backups are cold: the app stops while it is backed up, so the database is always consistent. FamilyOS's own `backups` folder is left out, so the same data is not stored twice.
- FamilyOS's own backups (Settings in FamilyOS, Backups) keep working and are stored in the app's data folder. Copy them elsewhere, or set a backup target, to survive losing this machine.
- Restoring a Home Assistant backup of the app replaces its data and removes FamilyOS's own local backups, because they are left out of it. Copy them elsewhere or use a backup target first.
- A Home Assistant backup of the app holds FamilyOS's server key (the `secret` file). Keep Home Assistant backup encryption on.

## Known limitations

- Only the `aarch64` and `amd64` architectures are published.
- The app asks for no extra privileges, host network or mounts.

## Support

Report problems at <https://github.com/onurceri/family-os/issues> for FamilyOS itself, or <https://github.com/onurceri/familyos-ha-apps/issues> for this packaging. FamilyOS is licensed under the AGPL-3.0.
