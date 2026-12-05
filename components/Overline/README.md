# Overline

The uppercase section label: 11px, 0.06em tracking, `text-tertiary`. It heads sidebar groups ("Types"), settings nav groups ("Vault"), pickers, history stats and the extension popup's lists.

- Name the group in one or two words: "Types", "Other ways", "This session". The text is set in sentence case in the source; the component uppercases it.
- `count` puts how many items the group holds on the right, in tabular numerals: "Logins 2".
- `action` adds one small text button after the count, like "Add" on a list of websites. Pass `{label, icon, onClick}` for the standard button, or any element.
- It carries no outer spacing. The pane or card it sits in sets the padding and the gap above it.
- Use `as="h2"` or `as="h3"` when the label heads a real section for screen readers.

Props: `children`, `count`, `action` (`{label, icon, onClick, disabled}` or an element), `as`, `id`, `className`.
