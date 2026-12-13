# SecretField

One labelled value in an item, inside a `FieldGroup`.

- Label column (136px, icon plus `small` text in `text-secondary`), value, and actions that appear on hover or focus.
- `secret` masks the value; Reveal sharpens it out of a blur and colorizes digits (`accent`) and symbols (`warning`).
- Clicking the value copies it. The copy button turns into a check and a "Copied" pill springs in. Pair every copy with a `Toast`.
- Children render under the value: a `StrengthMeter` under passwords. Pass `totp` (a base32 secret) to render a live `TotpCode` as the value; copying takes the current code.
- `href` renders the value as an outbound link; `copyable={false}` for read-only facts.
- For a secret the page does not hold yet, leave out `value` and pass `onReveal`: it is called the first time someone reveals the field and resolves to the value (or `null` to stay masked). Reveal is disabled while it runs. `length` sets the mask before the value is known. `copy` replaces the built-in clipboard write, for example to copy through a background page that clears the clipboard later; resolve `false` to skip the Copied state.
- `FieldGroup` wraps the rows: `surface`, `radius-lg`, hairline dividers.

Props: `label`, `icon`, `value`, `copyValue`, `secret`, `mono`, `multiline` (keeps line breaks, for keys and notes, and scrolls past 220px; a revealed multiline secret is not colorized), `href`, `totp`, `reveal`, `pinned`, `copyable`, `onCopy`, `onReveal`, `copy`, `length`, `children`, `extra`, `hint` (a tooltip to the right of the label, kept under about 380px of text so it clears the control; for rows that need a one-line explanation; pair with `pinned` and a control in `extra` for setting rows).
