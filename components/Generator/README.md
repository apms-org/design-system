# Generator

The password generator: the output with Generate another and Copy, its strength, the kind (Random, Passphrase, PIN) and that kind's options. The desktop app shows it in a dialog and in the Generate popover on a password field; the extension shows it in the popup's Generator tab and the inline fill menu.

- The app owns generating. Pass the current `value` and `options`; `onChange` receives only the changed option (`{length: 24}`), and the app merges it, generates a new value and saves the options if it remembers them. `onRegenerate` asks for a new value with the same options.
- Pass `strength` as `{score, bits, detail}` for the `StrengthMeter` under the output. Say how long it takes to crack in `detail` ("outlasts the universe offline").
- The output uses `Colorized` and re-blurs into each new value. Copy appears only with `onCopy`; pair it with a `Toast`.
- `onUse` adds one full-width primary button under the options. Name what it does: "Use password", "Copy and keep", "Fill password".
- `compact` tightens the spacing and the output text, for the 340px popover and the inline menu. `basic` leaves out Avoid look-alikes and the passphrase separator, for frames too small for a menu.
- The character sets fold into two columns when the generator is narrower than 260px.

Props: `value`, `options` (`mode`, `length`, `upper`, `lower`, `digits`, `symbols`, `avoidAmbiguous`, `words`, `separator`, `capitalize`, `number`, `pinLength`), `onChange`, `onRegenerate`, `onCopy`, `strength`, `onUse`, `useLabel`, `useIcon`, `useDisabled`, `regenerateKbd`, `compact`, `basic`, `className`.
