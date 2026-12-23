# SelectionBar

The strip over a list while several items are selected: how many, and Clear.

- It appears when a second item joins the selection (Command-click or Shift-click) and rises in under the search. The count is `accent` in tabular numerals.
- Clear empties the selection. The actions for the selection live in the detail pane, not here.
- Mark the selected rows with `ItemRow selected`.
- The vault list no longer uses it: while selecting, its `ListHeader` shows the count with Select all and Clear, and rows show `ItemRow checked`. Use the bar only where a list has no header to swap.
- `variant="bar"` takes the place of a page's toolbar while files are selected, as in the Vault: Clear, the count with `detail` (their total size), Select all, then `actions` on the right. Nothing below it moves.

Props: `count`, `detail`, `variant` (`strip`, `bar`), `onClear`, `onSelectAll`, `actions`, `className`.
