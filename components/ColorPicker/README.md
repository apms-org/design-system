# ColorPicker

Picks one color from a short fixed palette, such as a space's color. It works with indexes, so the palette stays in the app and the vault stores a number.

- By default it is a row of 22px swatches; the chosen one gets a ring in `text` with a `surface` gap. Use it where there is room, like the Edit space dialog.
- With `popover` it is a 32px button showing the current color (a neutral dot when `value` is unset, as for the Default space) that opens smaller 20px swatches below it. Use it in dense rows, like the spaces list in Settings. Picking a color, clicking outside, or Escape closes it.
- `label` names the group for screen readers ("Space color"); each swatch reads as the label and its number. `disabled` locks it, for a space that cannot change.
- Keep the palette to about seven colors that hold up in both themes. Never use color alone to tell spaces apart: the name is always next to it.

Props: `colors` (CSS colors, in index order), `value` (the chosen index), `onChange`, `label` (default "Color"), `popover`, `disabled`, `className`.
