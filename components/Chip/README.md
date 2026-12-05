# Chip

A small rounded button that filters a list or applies a preset.

- Use a row of chips to filter a log by kind ("All", "ADD", "EDIT") or to start a form from a preset ("Browse only", "Read secrets").
- Set `selected` on a filter chip; the chosen one turns ink. Leave `selected` unset on preset chips, which act once.
- `count` adds how many items the filter matches after the label, in tabular numerals. Watchtower's filters read "All 18", "Weak 4".
- One or two words each. For two to four exclusive options with no wrapping, use `SegmentedControl`.

Props: `selected`, `icon`, `count`, `disabled`, `onClick`, `children`, `title` (a native tooltip).
