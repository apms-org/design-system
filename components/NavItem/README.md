# NavItem

A sidebar row: icon, label, and a count or badge.

- 28px tall, `radius-sm`. Active rows take `fill-active`, `text` and weight 500.
- Counts are `text-tertiary` with tabular numerals. Replace the count with a `badge` (`{tone, text}`) when the number needs attention, as Watchtower does with the items it wants fixed.
- `dot` marks something worth a look that the number doesn't count, such as unreviewed activity next to Watchtower's badge. Give it a `label` for screen readers; it never stands in for the count.
- Pass `kbd` for action rows such as Lock vault: it shows the shortcut where the count would be.

Props: `icon`, `label`, `count`, `badge`, `dot` (`true`, a tone, or `{tone, label}`), `kbd`, `active`, `href`, `onClick`, `children` (the label, when `label` is empty).
