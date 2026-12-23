# MediaGroup

A dated group of a `MediaGrid`, inside `MediaGroups`.

- Label groups the way the item list does ("Today", "This week", "This month"), then by month ("November", "December 2025").
- Small groups share a line, as in Google Photos, so a library with one file a day doesn't become a column of single pictures.
- `onSelect` adds a check before the label on hover that takes the whole group. It stays visible while `selecting`.

Props: `label`, `count`, `selected`, `selecting`, `onSelect`, `children`, `className`. `MediaGroups` takes `children` and `className`.
