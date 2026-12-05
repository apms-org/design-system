# ShortcutRow

One keyboard shortcut in a list: what it does on the left, its keys on the right. Rows stack with hairlines between them.

- Read-only rows show keys the app does not let you change, like arrows, Esc or ⌘ click (`after="click"`).
- An `editable` row's keys are a button. Clicking it calls `onRecord`; the app then captures the next keydown and sets `recording`, `preview` (modifiers held so far), `message`, `tone` and `actions`.
- A range is one row: `keys={['⌘', '1']}` with `to={['9']}` reads "⌘ 1 to 9", and `detail` lists what the numbers pick on one line, cut with an ellipsis.
- `changed` marks a row that differs from its default with an accent dot, and with `onReset` shows a reset button.
- Use `message` for why a combo cannot be used ("⌘Q is reserved: it quits APM.") with `tone="danger"`, or for a clash with `tone="warning"` and `actions` (Cancel, Replace).

Props: `label`, `detail`, `keys`, `to`, `after`, `editable`, `recording`, `preview`, `changed`, `onRecord`, `onReset`, `message`, `tone` (`neutral`, `warning`, `danger`), `actions`, `emptyLabel` ("None"), `recordingLabel` ("Press keys…").
