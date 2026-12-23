# FactList

Facts about one thing, one `Fact` per line: an icon, the fact in `text`, and a quieter line that explains it.

- Lead with the value, not a label: "Dec 20, 2026", then "Added at 9:18 PM". The icon says what kind of fact it is.
- Use it in a narrow panel, such as the viewer's Info. In a page or dialog, use `KeyValueList`.

Props: `children`, `className`. `Fact` takes `icon`, `title`, `children`, `action`, `className`.
