# Code

A short value set in mono inside running text: a command word, a file name, a path, or the word to type to confirm.

- Mono at 0.92em of the text around it, on a `fill` pill with a faint border, in `text`. It never wraps, so keep it to a few words; add a class with `white-space:normal` for long paths.
- Use it for "Run `pm mcp add` in a terminal", "Stored in `audit.json`", "Type `Work` to confirm".
- For a command someone will copy, use `Command`. For more than one line, use `CodeBlock`.

Props: `children`, `className`.
