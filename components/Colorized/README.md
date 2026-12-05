# Colorized

A password or secret with its digits in `accent` and its symbols in `warning`, so 0 and O or 1 and l stand apart at a glance.

- Use it wherever a generated or revealed password is shown as text: the generator output, its history, a revealed `SecretField` (which uses it already), the extension's save prompt.
- Letters and spaces keep the surrounding color. Set the font with the parent: put it in `mono` text.
- It only colors. It never masks, copies or truncates; wrap it in a parent that clips if the line can run long.

Props: `value`, `className`.
