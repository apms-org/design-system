# ProblemRow

One problem inside a `FixStep`: its severity as a colored word, the problem's name, a short detail and a ⋯ menu. `ProblemList` holds the rows in one quiet `bg-subtle` box with hairlines between them.

- The problem's name is the row's heading ("Easy to guess"), and severity is a `plain` `Severity` in its own column, so a scan reads the problems, not the colors.
- Keep `detail` to one short line, usually pm's first sentence. When a step holds a single problem there is room for the whole explanation. Names of other items can be `link` buttons that open them.
- Rare actions live in `menu`: Dismiss for an open problem, Restore for a dismissed one. The ⋯ button is named "More for" the problem.
- `children` shows under the row, for example the form that asks why and for how long to dismiss it.
- `dismissed` mutes the row. List dismissed problems in their own `ProblemList` behind a quiet "Dismissed (n)" disclosure at the end.

Props: `severity`, `title`, `detail`, `menu`, `menuLabel`, `dismissed`, `children`. `ProblemList` takes `label` and `children`.
