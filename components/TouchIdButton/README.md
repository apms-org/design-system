# TouchIdButton

The "Unlock with Touch ID" button under the master password on the lock screen. It is a `secondary`, `lg`, full-width `Button` with the fingerprint icon.

- While Touch ID waits for a finger, set `scanning` and change the label to "Touch the sensor": the icon pulses `accent` and a band of light sweeps across the button.
- When macOS draws its own Touch ID glyph inline over the button, set `glyph` so the button's icon steps aside.
- Disable it while the key derives, while a wrong-password wait runs, and when the vault needs recovery.
- Pass a `ref` when the app has to know where the icon sits.

Props: `scanning`, `glyph`, `children`, `className`, plus any `Button` prop except `variant`, `size`, `block` and `icon`.
