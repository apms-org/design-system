APM is a local, zero-knowledge password manager. The interface should feel like a precision instrument that happens to be calm: monochrome, exact, quick to the secret you came for, and quiet everywhere else. Build every screen from the tokens and components below. When something is missing, extend the system in the same spirit before inventing a one-off.

## Principles

- **The secret is the hero.** Every screen exists to get one value into the clipboard or in front of the eyes, fast. Put the value, its copy action and its state in the first glance. Everything else steps back.
- **Ink, not color.** Hierarchy comes from `text`, `text-secondary` and `text-tertiary`, from weight, and from whitespace. The loudest control is `primary`, which is ink. Color is information: `accent` for focus and links, `success`, `warning` and `danger` for state.
- **Calm density.** 28px sidebar rows, 56px list rows, 48px field rows. Dense lists, generous panes: `space-12` side padding in the detail pane, `space-10` stacks on the lock screen.
- **Show the machinery, once.** APM is honest about cryptography. Name the real cipher and KDF (`XChaCha20-Poly1305`, `Argon2id`) in `mono-small` at the edges of the screen. Never in the way, never vague. Parameters nobody needs for the choice itself go in a `Disclosure`.
- **Every action answers.** A copy turns into a check and a toast. A wrong password shakes the field and, when the next try has to wait, counts down to it. A new one-time code rises into place. Silence reads as failure in a security tool.

## Voice and copy

- Address the person as "you". APM never says "we".
- Sentence case everywhere: "Unlock your vault", "Copy password", "Lock vault". Title Case only for proper nouns and product names.
- Lead with the verb on every control: "Unlock", "Copy", "Change password", "New". Pair each action with its result: the "Copy password" button produces the "Copied password" toast.
- Errors state what happened and what to do next, with the number that matters: "That password isn't right. Try again in 30s." No apologies, no "Oops".
- Use exact technical names in their real casing: `AES-256-GCM`, `XChaCha20-Poly1305`, `Argon2id`, `HMAC-SHA256`, `TOTP`, `SSH`, `Wi-Fi`.
- Use digits, not words, for numbers: "21 items", "30s", "118 bits". Relative time in lists ("2m", "Tue", "Sep 12"), full dates in the detail footer ("Created Mar 4, 2025").
- No emoji and no exclamation marks. Status carries an icon and a word, never a color alone.

Real copy from the product:

| Where | Copy |
| --- | --- |
| Lock headline | Unlock your vault |
| Lock idle line | Locked after a period of inactivity |
| Unlock progress | Deriving key · Argon2id · t=5 · 256 MiB · p=4 |
| Wrong password | That password isn't right. |
| Wrong password, wait | Try again in 30s |
| Unlock after wrong passwords | 3 wrong passwords since your last unlock · Last: today 14:02 from the CLI. Review activity |
| Touch ID button | Unlock with Touch ID, then Touch the sensor while it waits |
| Touch ID, fingerprint rejected | Touch ID did not recognise that fingerprint. Enter your master password. |
| Copy feedback | Copied password |
| Watchtower | Reused password. Also used by Notion, Spotify. |
| Watchtower, drawer | 5 problems, 3 fixes · Fixing all of them: +11 · Change the password |
| Watchtower, breach check | Only the first 5 characters of a hash of each password leave this computer. |
| Watchtower, activity | 4 wrong passwords before this unlock · This was me |
| Empty search | No matches for "stripe". Search looks at names, usernames, websites, types and spaces. |
| Read-only, newer vault | Read-only. This vault was updated by a newer pm. Update APM to edit it. |
| Read-only session | Read-only until 3:45 PM |
| AI requests, sidebar | 2 AI requests waiting for approval |
| AI request | Claude Desktop wants to edit an item · 2m ago. Reject, Approve. |
| AI request, rejected | Rejected · Claude Desktop was told no. |
| AI tool group | Utility: Password generation and pending requests. |
| MCP, connect | The first time Claude Code starts APM, you'll be asked to allow it. |
| MCP, paused | MCP is paused. Assistants can't read or change anything until you resume. Resume |
| MCP, bypass | Changes allowed for 43 min · Changes allowed without asking |
| MCP, always allow | Claude Code will add, change and delete items without asking you. Reads and connect requests still follow your settings. |
| AI assistant, revoke | Claude Code loses access on its next request. |
| AI assistants, empty | No assistants yet. Connect one above. |
| Maintenance, clear | Clear old versions. Deletes older copies of the vault for good. Your items stay as they are. Cancel, Delete 14 versions |
| Extension pairing | Connect Chrome to APM? The APM extension wants to fill logins, codes and passkeys from this vault. Deny, Connect. |
| Pairing code check | Check that the extension shows the same code. Only connect browsers you use. |
| Extension, not connected | APM isn't connected. Open the APM app, or run pm extension link once. |
| Field menu, locked | Unlock from the toolbar to fill. APM never asks for your master password inside a web page. |
| Save prompt | Save login for github.com? You just signed in. APM can fill it next time. |
| Fill on another site | This login is saved for a different website. Only continue if you trust this page. |
| Sync, signed out | Optional. Keep this vault in sync across your devices. Without an account, it stays on this device only. |
| Sync, new device | Maya’s Pixel (Android) wants to sync with your account. Check that Maya’s Pixel shows the same 4 words. Deny, Approve. |
| Sync, several waiting | Asked 2m ago · 1 of 2 requests |
| Sync, requests, sidebar | 1 sign-in request waiting for approval |
| Sync, notification | New sign-in request · Maya’s Pixel (Android) wants to sync with your APM account. |
| Sync, notification, locked | New sign-in request · Maya’s Pixel (Android) wants to sync with your APM account. Unlock APM to review it. |
| Sync, waiting | Approve on another device · Waiting for approval · Other ways: Use a link code, Email me a code |
| Sync, password changed | Your master password was changed on another device. Enter the new one to keep syncing. |

Copy is written for macOS. On a phone the app swaps the Mac words for the phone's own, through `U.os()` in `GUI/renderer/src/lib/util.js`. Pass every string that names Touch ID, the Keychain or the Mac through it.

| macOS | iPhone | Android |
| --- | --- | --- |
| Unlock with Touch ID | Unlock with Face ID | Unlock with biometrics |
| Turn off Touch ID? | Turn off Face ID? | Turn off biometric unlock? |
| Touch ID did not recognise that fingerprint. | Face ID did not recognise you. | Biometrics did not recognise you. |
| Your master password is kept in the macOS Keychain and released only after a fingerprint check. | Your master password is kept in the iPhone Keychain and released only after a Face ID check. | Your master password is kept in the Android Keystore and released only after a biometric check. |
| APM also locks when your Mac sleeps or the screen locks. | APM also locks when the iPhone locks. | APM also locks when the screen turns off. |
| Everything stays on this Mac. | Everything stays on this iPhone. | Everything stays on this phone. |

A phone has no terminal, so lines about pm change too: "pm uses the same entry." is dropped, and "pm and the app both ask" becomes "APM asks".

## Color

- Build every surface from the neutral ladder: `bg` for the detail pane and lock screen, `bg-subtle` for the sidebar, `surface` for anything raised (field groups, popovers, toasts, the search field). Set `fill` on tags, Kbd keys and monogram tiles, `fill-hover` on hover, and `fill-active` on the selected row.
- Separate panes with a 1px `border` hairline drawn as an inset box-shadow, never a thick rule. Controls take `border-strong`, and `border-hover` on hover.
- Text is `text` on every ground. Subtitles, field labels and inactive nav take `text-secondary`. Counts, timestamps and placeholders take `text-tertiary`, which holds 4.5:1 on `bg`, `bg-subtle`, `surface` and `fill` in both themes. `text-disabled` is for disabled labels only.
- The primary action is `primary` with `on-primary`: ink on paper in light, paper on ink in dark. Use it once per view at most (the "New" button, the unlock arrow once a password is typed).
- `accent` is a working color, not a brand wash. Use it for the focus ring (`focus` is its alias), links on hover, `accent-soft` info badges, and the digits in a revealed password. Never fill a large area with it.
- Status colors always travel with an icon and a word. `success` for 2FA on, strong passwords and sync. `warning` for reused, weak or aging secrets and the last 7 seconds of a one-time code. `danger` for wrong passwords, deletion and compromise. Their `-soft` pair is the ground behind them in badges and callouts.
- Revealed passwords are colorized character by character: letters in `text`, digits in `accent`, symbols in `warning`. This makes `0` against `O` and `l` against `1` readable at a glance.
- `mark-tile` and `mark-ink` render the app icon. The tile stays dark in both themes, like the icon in the Dock.
- `logo-plate` is the ground behind a website logo in an item tile: white in light, a tile grey in dark. `logo-ink-filter` inverts transparent logos whose ink is mostly dark (Vercel, GitHub) in the dark theme so they stay visible. Colored logos are left as they are, and opaque square icons fill the tile edge to edge.
- Input and button borders (`border-strong`) sit near 1.5:1 against `bg` by design. Every input carries a label or placeholder, and the focus state switches the border to `accent` with a 3px halo, which clears 3:1 on every ground.

### Themes

`themes.js` holds the themes. Settings, Appearance offers System, Light and Dark as the mode, then the other themes. Light and Dark are `native`: they use `tokens.css` as it is, and System picks one of them from the system setting. Every other theme is eight colors. `tokensFor()` derives the rest of the color tokens from them: hover and pressed fills, stronger borders, tertiary and disabled text, `primary` (the text color), the soft fills, and status colors for that ground. Secondary and tertiary text, `accent` and the status colors are moved toward black or white until they hold 4.5:1. The base, light or dark, follows how light the background is.

| Theme | Base | Look |
| --- | --- | --- |
| Dark | dark | APM default. Near-black, ink-first. |
| Light | light | APM default. White paper, ink type. |
| Midnight | dark | True black with a systemGray ramp. |
| Graphite | dark | Cool slate grays, quiet violet accent. |
| Nord | dark | Arctic polar night, frosted blue. |
| Catppuccin | dark | Mocha pastels on a soft base. |
| Tokyo Night | dark | Storm-blue depths, neon glow. |
| Rosé Pine | dark | Rose, gold and pine on deep violet. |
| Dracula | dark | Bold gothic contrast. |
| Gruvbox | dark | Warm retro ink on aged paper. |
| Paper | light | Crisp cool light, like a code review. |
| Cream | light | Warm stationery light. |

New theme (or Make your own) opens the theme editor: a name, Start from (Current colors or any theme above; a new theme starts from Graphite), and the eight inputs below, each a color picker and a hex field. A live preview shows the sidebar, list rows, buttons and badges. Four contrast checks read Pass, Auto-fixed or Low: text on background (7:1), secondary text on fill (4.5:1), accent on surface (4.5:1) and border on background (1.15:1). Saving applies the theme. Your own themes can be edited, duplicated, copied as JSON and deleted.

| Input | Key | Where it shows | Sets |
| --- | --- | --- | --- |
| Background | `bg` | Window and detail pane | `bg`, `on-primary` |
| Sidebar | `s2` | Sidebar and list ground | `bg-subtle` |
| Surface | `s3` | Cards, menus, dialogs | `surface` |
| Fill | `s4` | Hover, tags, tiles | `fill`, `fill-hover`, `fill-active` |
| Border | `b1` | Hairlines and dividers | `border`, `border-strong`, `border-hover` |
| Text | `t1` | Titles and body | `text`, `primary`, `primary-hover` |
| Secondary text | `t2` | Labels and metadata | `text-secondary`, `text-tertiary`, `text-disabled` |
| Accent | `accent` | Focus, links, selection | `accent`, `accent-hover`, `accent-soft`, `on-accent` |

## Typography

- Set everything in Geist (`--font-sans`) and Geist Mono (`--font-mono`), both shipped as variable woff2 files in `fonts/`.
- Use `display` exactly once per screen (the lock headline, the Watchtower score). `title-1` names the open item. `title-3` heads panes ("All items"). `body` is the default, `body-medium` is for row titles and values that must stand out, `small` for labels and subtitles, `caption` for metadata.
- Section labels in the sidebar use `overline`: 11px, uppercase, 0.06em tracking, `text-tertiary`.
- Anything a person may compare character by character goes in mono: keys, hashes, fingerprints, account IDs, hosts, the cipher line. Use `mono` for values and `mono-small` for footers.
- One-time codes use `code` (or 15px mono inside a field row), split into two groups of three with a thin gap: `481 062`.
- Tighten display sizes (`-0.028em` at 32px down to `-0.011em` at 15px). Leave 13px and smaller at 0. Use `tabular-nums` wherever digits align: counts, timers, times.

## Layout and spacing

- The window is three panes: sidebar `sidebar` (248px, `bg-subtle`), list `list-pane` (340px, `bg`), detail (fluid, `bg`). The top `titlebar` (48px) of each pane is a drag region; macOS traffic lights sit at 16px, 17px.
- Spacing is a 4px grid. `space-2` between related controls, `space-3` between a tile and its text, `space-6` inside cards, `space-8` between detail sections, `space-12` detail side padding.
- Sidebar rows are `control-sm` tall with `radius-sm`. List rows are `row` tall with `radius-md`, inset `space-2` from the pane edge. Field rows are at least 48px with a 136px label column.
- Group list items by recency under sticky headers ("Today", "This week", "This month", "Earlier") with the count on the right.
- Density is a setting in Settings, Appearance: Comfortable (the default) or Compact, which fits about 30% more rows in the item list. Compact sets `--row` to 44px (`html[data-density="compact"]{--row:44px}`, the first line of `GUI/renderer/css/shell.css`) and tightens the list and detail around it: 26px tiles, sidebar rows and group headers, 13.5px row titles, and field rows from 40px.
- The detail column caps at 720px so long values stay readable on wide windows.
- Settings is two panes: a 232px `bg-subtle` nav with a search field and uppercase group labels, and a 720px column with 52px above it. Each page is a `PageHeader` followed by `Card`s 16px apart.
- Top-level views that are not the vault (History, Authenticator) scroll as one page: a `PageHeader` with `size="lg"`, 28px below it, in a 900px column (1040px for Authenticator). Watchtower uses the default `PageHeader` (`title-1`) with its score line 16px below, so the first problem sits above y 300 in a 1280×860 window. The Vault does the same: one storage line under the title, a 48px toolbar that sticks in the titlebar row, and the first picture above y 230. It uses the full width up to 1440px.

## Shape and elevation

- Radii: `radius-sm` for small controls and nav items, `radius-md` for buttons, inputs, rows and tiles, `radius-lg` for field groups, toasts and the large tile, `radius-xl` for dialogs, `radius-full` for badges, switches and rings, `radius-icon` (22%) for the app icon.
- Elevation is rare. `shadow-xs` on controls, `shadow-sm` on field groups, `shadow-md` on toasts and popovers, `shadow-lg` on dialogs. In dark, shadows become a 1px white edge because shadow disappears on near-black.
- Primary buttons and the app icon carry `shadow-highlight`, a 1px inner top light that makes them read as pressable objects.
- Do not stack borders and shadows on the same flat element. Panes use hairlines; objects use elevation.

## Motion

Motion confirms that something happened. It never decorates.

| Variable | Value | Use |
| --- | --- | --- |
| `--ease-out` | cubic-bezier(.16, 1, .3, 1) | Entrances, reveals, the segmented thumb |
| `--ease-in-out` | cubic-bezier(.65, 0, .35, 1) | The shake, the key-derivation bar |
| `--ease-spring` | cubic-bezier(.34, 1.4, .64, 1) | Switch thumb, the "Copied" pill |
| `--ease-soft` | cubic-bezier(.2, .8, .2, 1) | Small movements inside a control: the `ChoiceTile` arrow nudging on hover, a `Meter` filling, a page fading up 4px as it opens |
| `--dur-fast` | 120ms | Hover and press color changes |
| `--dur-base` | 200ms | Focus halos, small state changes |
| `--dur-slow` | 360ms | Entrances, reveals, toasts |

- Press: buttons scale to 0.97, icon buttons to 0.92.
- Unlock: the field locks, a 2px bar fills while the key derives, then the bird flies up and out of its tile as the vault fades in.
- Touch ID on the lock screen runs inside the "Unlock with Touch ID" button, like the macOS lock screen: while the window has focus macOS draws its own fingerprint glyph over the button's icon and the label reads "Touch the sensor". There is no system dialog. After a rejected fingerprint it stays off until you press the button again. Where inline Touch ID is not available, the system dialog is offered once per launch.
- Wrong password: a 420ms damped shake on the field, the error line fades down.
- Agent approval: the sheet drops 10px into place over `dur-slow`. A recognized finger sends a band of light up the Touch ID ridges, they fade and shrink, and a `success` ring and check draw in. A wrong finger flashes the ridges `danger` with the same 420ms damped shake. The sheet leaves in 280ms.
- One-time codes: each new code rises 5px out of a slight blur. The ring drains continuously and turns `warning` for the last 7 seconds.
- Reveal: the value sharpens out of a 3px blur.
- Lists: rows fade up 4px with an 18ms stagger, capped at 10 rows.
- Dialog steps: when a dialog moves to its next step (New item: the type grid to a type's form), the body slides 12px forward and fades in over `dur-base`, and slides the other way going back. A dialog that changes size eases its width over the same 200ms.
- Choosing in a grid: one highlight glides between cards over `dur-base` with `ease-out`, following the pointer and the arrow keys. It appears in place the first time instead of sliding in.
- Honor `prefers-reduced-motion`: every animation above is removed and state changes happen instantly.

## Iconography

- Icons are Lucide, the icon set shadcn/ui uses, drawn at 16px with a 1.75 stroke (14px in badges and captions, 20px on the lock field). Render them with the `Icon` component by name; the Icons asset group holds the SVG sources.
- Icons inherit `currentColor`. Resting icons are `text-tertiary`, active ones `text`, status icons take their status color.
- Every item type has one icon, its `icon` in `GUI/renderer/src/lib/types.js`. The table after this list names all 25.
- Logins show the site's own logo on a `logo-plate` tile (`ItemIcon` with `src`), and a monogram tile (the first letter) until the logo arrives, when the site has none, or when website icons are off. Other types show their type icon in the tile. The app, the extension popup, the menu on the page and the passkey sheets all use the same tile.
- APM fetches a logo only from the site itself and caches it on this computer. Never load one from a third-party favicon service: a stranger would learn which accounts you have. The logo belongs to the first website of a login that APM can fetch, so `localhost`, IP addresses and `.local` names keep the monogram.
- "Show website icons" in Settings, Appearance turns logos off for the app and the extension alike, and "Clear icon cache" deletes the cache. Every surface must still read well with monograms only.
- Settings, MCP uses `mcp`, the Model Context Protocol mark, in the nav. It is the one icon that isn't Lucide: the official logo redrawn as three strokes on the 24 grid, at the mark's own 1.5 stroke so its parallel lines stay apart at 16px. Never use it for anything but MCP.
- Assistant logos in Settings, MCP ship with the app, taken from Simple Icons or the vendor's own site, and are never fetched while it runs. One-color marks draw in `currentColor`, so they follow the label in both themes; multicolor marks keep their colors and must read on light and dark. An assistant without a mark keeps its monogram.
- The brand mark is the bird from the app icon. Use `Mark` with `tile` for the app icon (lock screen, space switcher) and bare `Mark` in running text. Never recolor the tile or rotate the bird.
- The macOS app icon has one source: `GUI/build/AppIcon.icon`, an Icon Composer document. It is the bird (`Assets/bird.svg`, the same paths as `brand/square`) as a white glass layer over the `mark-tile` fill. Edit it in Icon Composer and check all four styles, Default, Dark, Clear and Tinted, before you ship. Packaging compiles it into `Assets.car`, so macOS 26 and later draw the glass, the Dock shadow and the styles themselves. `GUI/build/icon.icns` is the fallback for older macOS; rebuild it whenever the bird changes. Never set a Dock image in a packaged build, because a bitmap replaces the system treatment. `pnpm icon:dev` in `GUI/` renders the Default style for development runs.

Item type icons, by the groups of the New item dialog:

| Group | Types and icons |
| --- | --- |
| Identity & personal | Logins `globe`, Authenticator `timer`, Secure notes `sticky-note`, Wi-Fi `wifi`, Identities `id-card`, Medical `heart-pulse`, Travel `plane`, Contacts `contact`, Recovery codes `life-buoy` |
| Developer & infrastructure | API keys `key-round`, Tokens `ticket`, SSH keys `key-square`, SSH hosts `server`, Cloud credentials `cloud`, Kubernetes `ship-wheel`, Docker registries `container`, CI/CD secrets `workflow`, Certificates `file-key` |
| Finance & legal | Banking `credit-card`, Licenses `award`, Legal `scale` |
| Media & files | Documents `file-lock-2`, Photos `image`, Audio `music`, Video `video` |

## Components

Mount the real components from the bundle (`window.APM`). Each card in the index has props, states and a live preview.

- `PasswordInput` is the lock field: lock icon, reveal toggle, and an arrow that turns `primary` once a password is typed. It detects Caps Lock and shakes on error.
- `ItemRow` plus `ItemIcon` build the list. `SecretField` rows inside one `FieldGroup` build the detail. Put a `StrengthMeter` under every password and a `TotpCode` in every one-time code row.
- Every copy shows a `Toast`. `SecretField`, `KeyValue`, `CodeBlock` and `Command` copy through `APM.copyText(text)`; use it for any other copy too. It writes the text to the clipboard and returns a promise that always resolves, even when the clipboard refuses, so it can't tell you the copy worked. It doesn't show a toast or clear the clipboard later.
- `NavItem` builds the sidebar; show counts in `text-tertiary`. Watchtower's `Badge` counts the items it wants fixed, the same number as its Fix these first tab, `danger` when one is critical and `warning` otherwise. Activity to review is a `dot` beside it, never added into the number.
- Keyboard first: ⌘K focuses search, ⌘L locks, arrow keys move the selection, Esc clears search. Show shortcuts with `Kbd`.
- A login can hold several websites: the main one in `website`, the others in `urls`. List them together under "Websites", one per row in `mono`, with Add at the end. APM fills the login on any of them.
- Moving data in and out is one flow in three steps, shown with `Stepper`: Source, Review, Done. `ChoiceTile` in a `ChoiceGroup` picks the source app or export format, and `FileDrop` takes the file.
- Review before you write. A `StatGroup` counts what a file brings (New, Already in vault, Conflicts, Possible duplicates, Can't import, Passkeys), and each count filters the list. Every item is a `ReviewRow` whose trailing control says what happens to it (Add, Skip, Merge, Replace, Keep both). Expanding a row shows a `CompareTable` of your vault against the file, secrets masked until you reveal them.
- An import never overwrites silently. Items whose values clash stay on Skip until you choose, a merge only fills gaps, and the result offers "Undo import".
- Settings pages are a `PageHeader` and a stack of `Card`s. Settings that change something go in `SettingRow`s inside a `flush` card; live state on the right is a `Status` ("Up to date", "Newer than APM"). Read-only facts go in a `KeyValueList` of `KeyValue` rows.
- Every view and card can show the `pm` command that does the same thing, as a `Command`. "Show pm commands" in Settings, Appearance hides them all.
- `ChoiceTile` with `variant="list"` picks from a short stack (encryption level, the space to move an item to). With `arrow` it leads to the next screen (Welcome, and the other ways to join APM Sync).
- `Stepper` with `layout="spread"` runs a flow that owns the window, such as recovering a vault. `StepList` numbers instructions you follow once, and a `CodeBlock` holds config to paste.
- Errors for a whole form or dialog are a `Hint` with `tone="danger"`. Filters over a log are `Chip`s. Watchtower's score is a number on the `display` scale with "of 100" and its grade, then pm's trend ("+6 since Oct 1") with a `Sparkline` of recent days. Show the trend only when pm sends one; never work it out in the app. Inline text actions ("Add some", "Choose another file") are `Button` with `variant="link"`.
- AI assistants connect without a token. Settings, MCP is four cards, plus a fifth, "Settings", between Assistants and Requests: "Connect an assistant" (a `SegmentedControl` of the most used assistants, each with its logo and name, and the rest under More, then a `StepList` with the one command in a `CodeBlock`, or an "Add to <name>" button for one-click installs, the restart step, and "The first time <name> starts APM, you'll be asked to allow it."), "Assistants" (`SettingRow`s with last use, use count and the tool groups it may call, Edit permissions and Revoke), "Requests" (pending first with Reject and Approve, `danger` for a delete, then recent ones with a status `Badge`, how they were decided, and the receipt or error), and "Legacy tokens" only while old tokens exist. The sidebar shows how many requests are waiting.
- The MCP "Settings" card is `SettingRow`s: Pause MCP (`Switch`), Approve with (`SegmentedControl`: "Touch ID or click", "Touch ID only", the second disabled without Touch ID), Requests expire after (`Select`), New assistants ("Ask me", "Don't allow"), Ask before reading secrets (`Switch`) and Default permissions (a summary of tool groups and Edit). While paused, a `warning` `Callout` with Resume heads the page. Each assistant row has a Changes menu (Ask every time, Allow for 1 hour, Always allow) and a `warning` `Badge` while changes skip the prompt; Always allow asks first in a `danger` confirm. Loosening a setting needs the vault unlocked; show the backend's refusal as it is.
- When an agent asks while you work elsewhere, APM shows an `ApprovalSheet` on top of every window and Space, full-screen apps included: who is asking, the item and the fields it would write (secrets masked), and the 15 minute expiry. With Touch ID, touching the sensor approves: the `TouchIdGlyph` scans, ticks and the sheet fades out. Without it, Space approves. Esc and Reject always reject, and nothing the agent sends can approve.
- When the vault is read-only, say why and until when in the sidebar foot: a `warning-soft` note ("Read-only until 3:45 PM"), or, for a vault written by a newer pm, "Read-only. This vault was updated by a newer pm. Update APM to edit it." Edit controls stay visible but disabled.
- Settings, Maintenance shows results, not tools. The checks only read, so they run when the page opens: each is a `SettingRow` with a `Status` ("No problems", "Verified"), and a button appears only when there is something to do ("3 problems with your items", Review). Next come the saved versions with the space they use and "Clear…", then Destroy this vault alone in a `danger` card with "Save a backup first". Say "saved versions" here, never commits, snapshots, prune or squash; those belong to History and `pm`. A button that opens a dialog before it deletes ends in "…".
- Watchtower shows what pm found, it never decides on its own. The page is a title row (Rescan, Clean up), one score line, then the tabs Fix these first, Setup, Activity and Trust. On Fix these first, one row of filter `Chip`s with counts ("All 18", "Weak 4") uses pm's category names, and each `FindingRow` has one `Severity` chip per kind in those same words, sorted by the points fixing it brings back. A row opens a `Drawer` with the item's logo, "5 problems, 3 fixes" and "Fixing all of them: +11", then one `FixStep` per fix: the item's problems grouped by the fix that clears them, biggest gain first. Each step lists its problems as `ProblemRow`s and carries its own buttons, so the main action sits with the step it fixes: step 1's first button is the view's one `primary`, and the drawer has no foot. Dismiss and Restore live in each problem's ⋯ menu; Dismiss asks for a reason and how long, and dismissed problems wait under a quiet "Dismissed (n)" at the end. Setup checks are `SettingRow`s with a fix button, Activity is a list of `EventRow`s with "This was me", and Trust levels take the severity tones.
- After wrong master passwords the field waits: no wait for the first 3, then 30s, 1m, 5m, 15m and 1h. The field is `disabled` and a `warning` line counts down; from the 3rd failure a quiet line says waits get longer and links to recovery. By default that is all: waits never turn into a lockout. Settings, Security has an opt-in "Require recovery after wrong passwords" (Off, After 5, After 10, After 20), which counts wrong passwords in a row from pm and the app alike. It can only be turned on once the vault has a recovery key or trustee shares, and it asks first in a `warning` confirm. Once it trips, the lock screen swaps the field for a `warning` `Callout`, "Recovery needed", with Recover vault as its `primary` button, and the Touch ID button is disabled. Never threaten data loss.
- APM Sync is optional and off by default. Signed out, it exists only as Settings, Account and sync: a `PageHeader` and one card of three facts (end-to-end encrypted, the master password stays on the device, optional) with Sign in and Create account. No banners, badges or prompts anywhere else. Signed in, the page is Account (email, Sign out), Sync (a `Switch`, then a `SyncStatus` row with the last sync and Sync now, or Enter password after a password change), Devices (`DeviceRow`s, pending first with Review, others with Revoke in a ⋯ menu, Link a device in the head) and a danger card to delete the account. The sidebar foot shows a small `Avatar` and a `SyncStatus` line only while signed in. The Account row leads with the account's `Avatar` (photo, or initials from the name or email) and offers Edit profile: a display name and a photo, cropped and shrunk to 256×256 JPEG of 200 KB or less on the device before it's sent. While syncing, the status row shows a `SyncProgress` ("Receiving 120 of 480") and Sync now stays disabled with its label; never a spinner in an empty button. Device rows show the platform's own mark (Apple, Windows, Android, Tux) in one color.
- A device joins an account with 4 matching words (`ApprovalWords`), a link code, or an email code. The waiting device shows its words large, a pulsing "Waiting for approval", and the other two ways as `ChoiceTile`s. The approving device shows a small dialog like extension pairing: the device's icon, "<name> (<platform>) wants to sync with your account", the words, Deny and Approve. It opens by itself over any view, never only in Settings. When several devices wait, they queue oldest first and the foot says "1 of 2 requests". Closing it is not a denial: the sidebar foot shows a line, "1 sign-in request waiting for approval", that opens it again. It is the same `accent-soft` line as waiting AI requests, drawn by the app's own `.side-alert` class in `GUI/renderer/css/shell.css`, not a component. The dialog also comes back on the next unlock. Every signed-in device also posts a system notification, "New sign-in request", with the device's name and platform only. Never put the words or anything from the vault in it. Post it once per device, and add "Unlock APM to review it." while locked. Clicking it brings APM forward, unlocks, then opens the dialog. Link a device shows a `QRCode` of the payload, the plain code with Copy, and the 10 minute expiry in the foot.
- The Vault (photos, videos and audio) puts the pictures first. Files sit in rows of equal height at their own shape (`MediaGrid`), under dated `MediaGroup`s, with the name, type and size under each. The toolbar holds the type `Tabs` with counts, search, sort and a grid or list switch; while files are selected a `SelectionBar` with `variant="bar"` takes its place. Storage is one line under the title: a `UsageMeter` with `layout="inline"` in APM Cloud, the number and size of the files in a vault without an account, which has no quota. Never show a waveform, a thumbnail or a length that isn't the file's own.
- Adding files to the Vault never blocks the app. Files dropped on the page (`DropOverlay`) or picked with Add files queue in a `TransferTray` that stays over every view until they are in. A full quota or a lost connection stops the queue once, with one reason and Retry, not once per file.
- Connecting the browser extension asks in the app first: a small dialog with the app icon, "Connect Chrome to APM?", the 6-digit pairing code split 3 and 3 in large mono, a note to check the extension shows the same code, the expiry in the foot, and Deny and Connect.

## Browser extension

APM for Chrome fills logins, one-time codes and passkeys from the vault through the APM app on the same computer, or through `pm` when the app is closed. It never opens `vault.dat` and never holds the master password or a private key. Its surfaces are built from the same tokens and components, plus the classes in `patterns/extension.css`, which the extension copies with `pnpm ds:sync`.

| Surface | Root class | Size | Where it lives |
| --- | --- | --- | --- |
| Toolbar popup | `.px` | 380 × 580 | The toolbar button, `Alt+Shift+A` |
| Field menu | `.im` | 328 wide, up to 560 tall | In-page extension frame, 6px under the field or above it when there is no room |
| Save and update note | `.np` | 360 wide | In-page extension frame, 12px from the top-right corner |
| Toast | `.pr-toast` | 360 wide | In-page extension frame, under the note |
| Passkey sheet | `.sheet` | 400 wide | In-page extension frame, centered over a scrim |
| Options page | `.opt` | A full tab, one column under 720px | The extension's options tab |

- **Never ask for the master password inside a web page.** A page can draw a fake prompt, but it cannot draw inside the toolbar. When APM is locked, the field menu and the passkey sheets say so and send you to the toolbar popup or Touch ID.
- **In-page UI runs only in extension frames.** The field menu, the notes, the sheets and the toasts are extension pages in an iframe inside a closed shadow root. The page cannot read, restyle or click into them, and the extension never adds its own markup or styles to the page, except the field icon, a button in its own closed shadow root.
- **Prompts sit top-right, sheets are centered.** Save and update notes and toasts wait in the top-right corner and never cover the form. A passkey sheet answers a request the page just made, so it centers over an `overlay` scrim. Esc, the close button or "Not now" dismiss every one of them.
- **Keyboard first.** In the field menu, ↑ and ↓ move the highlight, Enter fills it and Esc closes the menu, while focus stays in the page's field. The commands are `Alt+Shift+A` to open APM, `Alt+Shift+F` to fill the best login, `Alt+Shift+G` to fill a strong password and `Alt+Shift+L` to lock. Show them with `Kbd` as ⌥ ⇧ A on a Mac. "Copy the one-time code" has no default key.
- **Works without the app, after one link.** With the app closed, the extension talks to `pm` through the browser's native messaging. Wherever the extension asks you to connect, show the next step as a `Command` (`pm extension link`), with `block` in the popup. Say which side holds the key: "the APM app" or "pm on this computer".
- **Name the site, always.** The menu head shows the host in `mono-small`, and every prompt puts it in the title ("Save login for github.com?", "Sign in to github.com"), so a frame on the wrong page is obvious.
- **One job per surface.** The popup finds, copies and edits. The menu fills. A note saves. A sheet creates or signs with a passkey. Anything else links to the popup instead of growing the in-page UI.
- **Ask before filling on another site.** A login fills only on its own websites. On any other page the popup asks first ("Fill once", "Fill and remember"), and "Fill and remember" adds the site to the login.
- **Copy is short and exact.** Titles ask a question when you decide ("Update the password for maya@example.com?") and state a fact when you cannot act ("APM is locked", "Not filling here"). Buttons name the result: Fill, Save, Update, Save passkey, Sign in, "Use this browser instead". Errors say how to fix it: "APM isn't connected. Open the APM app, or run pm extension link once."

## Phones

The iPhone and Android apps are being rebuilt natively, from the same tokens and rules as the desktop app.

- **iPhone is SwiftUI.** Text is SF Pro through Apple's text styles, icons are SF Symbols (`ApmIcon` maps each design-system icon name to one), and system controls such as the tab bar and segmented controls keep iOS Liquid Glass.
- **Android is Jetpack Compose.** Text is Geist at the same sizes, in sp. Icons are APM's own set, not Material icons.
- **The native ports live in `native/ios` (a Swift package) and `native/android`.** Their token files, `ApmTokens.swift` and `ApmTokens.kt`, are generated from `tokens.json` and `themes.js` by `scripts/native-tokens.mjs` (`pnpm tokens:native`; `pnpm build` runs it too). Never edit them by hand: change the tokens and run the script.
- **Text follows the phone's text-size setting.** The sizes below are at the default size. On iPhone each style is an Apple text style, so it scales with Dynamic Type.
- **Touch targets are at least 44 pt on iPhone and 48 dp on Android** (`touch-min`), in both directions. When the drawn control is smaller, pad its hit area.
- **Switches use APM's `primary`, not iOS green.** The track is ink in light and near-white in dark, with an `on-primary` thumb, as on desktop.
- **One pane at a time, four tabs.** Vault, Codes, Watchtower and Settings. The Watchtower tab carries the same count as the sidebar `Badge` on desktop, capped at 99+, and `danger` when a problem is critical.
- **Toasts sit just above the tab bar,** across the width with 12px either side.
- **Item details follow the iPhone's Passwords app.** One grouped card holds the item's icon, name and type, then a row per field: the label on the left in `text`, the value on the right in `text-secondary`, both `body`. A value that doesn't fit on one line stacks under its label. Only revealed secrets, keys and recovery codes use SF Mono; IDs and phone numbers stay in SF Pro with even-width digits. Tap copies (a website opens). Press and hold for Copy, Reveal, Show in Large Type and Open Website. Build them from `ApmFieldRow`, `ApmLargeType` and `apmGroupedList()`.
- **Grouped screens have no borders.** `phone.grouped` in `tokens.json` sets the page one step back from its cards: the page is `fill` in light and `bg` in dark, cards are `surface` and `fill`, and the hairlines between rows are `border` and `border-strong`.
- **No keyboard shortcuts, tooltips or pm command hints.** There is no hover to show a tooltip and no terminal to run pm in. `Kbd` and tooltips are hidden wherever there is no hover, and Settings, Appearance drops "Show pm commands".

The phone type scale is `phone.type` in `tokens.json`. Sizes are pt on iPhone and sp on Android, at the default text size; `code` and `code-large` are monospaced. `large-title`, `title-1` and `title-2` tighten slightly (letter spacing -0.02, -0.016 and -0.01).

| Style | Size / line | Weight | iPhone text style | Use |
| --- | --- | --- | --- | --- |
| `large-title` | 34 / 41 | 700 | `largeTitle` | The screen title before it scrolls into the top bar. Once per screen. |
| `title-1` | 28 / 34 | 700 | `title` | Item names on the detail screen, the lock screen headline. |
| `title-2` | 22 / 28 | 700 | `title2` | Sheet titles and empty-state headlines. |
| `title-3` | 20 / 25 | 600 | `title3` | Section titles inside a screen, such as the Watchtower score label. |
| `headline` | 17 / 22 | 600 | `headline` | Row titles that need weight, the top bar title, button labels. |
| `body` | 17 / 22 | 400 | `body` | Row labels, field values, running text. |
| `body-medium` | 17 / 22 | 500 | `body` | Selected or emphasized row labels. |
| `callout` | 16 / 21 | 400 | `callout` | Descriptions under a control, callout text. |
| `subheadline` | 15 / 20 | 400 | `subheadline` | Row subtitles such as a login's username, values on the right of a row. |
| `subheadline-medium` | 15 / 20 | 500 | `subheadline` | Chips, badges and segmented-control labels. |
| `footnote` | 13 / 18 | 400 | `footnote` | Group headers and footers. |
| `caption` | 12 / 16 | 400 | `caption` | Timestamps and counts beside a row. |
| `caption-medium` | 12 / 16 | 500 | `caption` | Tab bar labels and small status words. |
| `code` | 17 / 22 | 500 | `body` | Passwords, keys and other secret values. |
| `code-large` | 28 / 34 | 500 | `title` | One-time codes on the Codes screen and in a login. |

Phone sizes are `phone.size` in `tokens.json`, in pt on iPhone and dp on Android:

| Size | iPhone | Android | Use |
| --- | --- | --- | --- |
| `touch-min` | 44 | 48 | The smallest anything tappable may be, in both directions. |
| `control` | 44 | 48 | Buttons, text fields and the search field. |
| `control-lg` | 50 | 50 | The one full-width primary button at the bottom of a sheet or the lock screen. |
| `row-min` | 44 | 48 | One-line list rows. |
| `row-two-line` | 60 | 60 | Rows with a label above a value, as in a login's fields. |
| `item-row` | 64 | 64 | Vault list rows with a 40 pt item icon. |
| `gutter` | 16 | 16 | Side margin of every screen and the inset of grouped lists. |
| `group-gap` | 24 | 24 | Space between two list groups, header included. |
| `item-icon` | 40 | 40 | Item icons in lists. |
| `item-icon-lg` | 64 | 64 | The item icon at the top of the detail screen. |
| `icon` | 22 | 24 | Icons in rows and top bars. On iPhone SF Symbols scale with their text style; this is the size at the default text size. |

## Accessibility

- Focus is always visible: a 2px `focus` outline at 2px offset, or the `accent` border with halo on fields.
- Text pairs hold 4.5:1 in both themes (checked for `text`, `text-secondary`, `text-tertiary`, `accent`, and every status color on its grounds and soft fill).
- Icon-only buttons carry an `aria-label` and a tooltip title. Status never relies on color alone.
- On desktop, hit targets in the list and detail are at least 28px tall; the lock field and buttons are 40px. Phones need more: at least 44 pt on iPhone and 48 dp on Android (`touch-min`, see Phones).
