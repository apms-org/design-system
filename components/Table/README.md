# Table

Rows of facts in a grid: the audit log, trust scores, the environment variables a command gets, the before and after of re-encrypting.

- `variant="card"` (the default) is a raised list: `surface`, a hairline border, `radius-lg`, `shadow-xs`. `variant="inset"` sits inside a dialog or a field: `bg-subtle`, `radius-md`, no shadow.
- Rows are `TableRow`s split by hairlines. Text is 13px `text-secondary`; make the cell that names the row `text`.
- `head` adds a header row of uppercase 11px labels on `bg-subtle`. Give the table a `label` when it is a real table for screen readers; the head cells become column headers.
- The columns come from the `--apm-table-cols` variable, so an app can change them at each width and hide a column there. `columns` sets them inline for a fixed table. `--apm-table-gap`, `--apm-table-pad`, `--apm-table-row-h` and `--apm-table-color` tune the rows of one table.
- A `TableRow` with `onClick` is a button that highlights on hover (trust scores open their item). `hover` highlights every row, for long logs. `tone="danger"` tints a row that needs attention, such as a failed unlock.

Props: `head`, `children`, `variant`, `hover`, `columns`, `label`, `className`, `style`. TableRow props: `head`, `tone` (`danger`), `onClick`, `children`, `className`.
