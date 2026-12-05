# DiffRow

One field that changed between two versions: its name, the old value struck through on `danger-soft`, an arrow, the new value on `success-soft`.

- The name is in the sans font at a 88px minimum so stacked rows line up; the values are mono and truncate.
- Never show a secret in a diff. Mask both sides ("••••••") and let the name say what changed.
- Show the first three changed fields under a `TimelineItem`; the item's `meta` names all of them.

Props: `label`, `from`, `to`, `className`.
