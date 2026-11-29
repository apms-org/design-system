# SyncStatus

Where APM Sync stands, as an icon and a word. It appears only when you are signed in to an APM account; signed out, nothing is shown anywhere.

| `state` | Word | Tone |
| --- | --- | --- |
| `idle` | Up to date | `success` |
| `syncing` | Syncing (the icon turns) | neutral |
| `offline` | Offline | `warning` |
| `error` | Sync error | `danger` |
| `pending` | Waiting for approval | `accent` |
| `password` | Needs your new password | `warning` |
| `off` | Sync off | neutral |

- While syncing, show a `SyncProgress` under it instead of a spinner.
- `detail` follows a middot in `text-tertiary`: the last sync ("2m ago") or the device count. Put the full error message in a `Callout` on the settings page, not here.
- `size="md"` sets it at 14px with the word in `text`, as the title of a `SettingRow` next to other row titles. The sidebar uses the default `sm`.
- In the sidebar foot pass `onClick` to make it a quiet 28px button that opens Settings, Account and sync.
- The icon carries the color; the word stays `text-secondary`, so the line reads in both themes. With reduced motion the syncing icon stands still.

Props: `state`, `size` (`sm`, `md`), `detail`, `children` (replaces the word), `onClick`, `title`, `className`.
