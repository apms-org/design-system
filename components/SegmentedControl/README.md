# SegmentedControl

Two to five mutually exclusive views, switched in place.

- The raised thumb slides between options on `--ease-out`.
- Use short labels; add an `icon` only when every option has one.
- `iconOnly` hides the labels and keeps them as the tooltip and the accessible name. Use it only for a pair everyone knows, such as grid and list.
- `media` puts any 16px node before the label, such as an app's logo. Give it to every option or to none.
- When there are more choices than fit, list the rest in `more`. They open from a last "More" segment with a chevron, in a `Menu`. Once one is picked, that segment shows its media and label and holds the thumb. Show at most five options before More, and fewer when they don't fit the width. Never cut a label.
- Arrow Left and Right move the selection and wrap, Home and End jump to the ends. The selected option is the one Tab stop. On More, the arrows only move focus; Enter, Space or Arrow Down opens the menu, Esc closes it and focus returns to More.
- `disabled` on an option keeps it visible but not selectable, for a choice this Mac can't make (Touch ID only without Touch ID). Say why in its `title` and in the description next to the control. Arrow keys skip it.
- A host can draw every segmented control natively with `APM.setNativeSegments(adapter)`, before the first render. The iPhone app does this so they get iOS Liquid Glass. The web control stays in place but invisible (`.is-native`, hidden from screen readers) to hold the layout, and the adapter places the native one over it. Picks come back through `onPick(index, fromMore)` and go through `onChange` as usual.

Props: `options` (strings or `{value, label, icon, media, disabled, title}`), `more` (the same shape), `moreLabel` (default "More"), `moreWidth` (menu width, default 240), `value`, `defaultValue`, `onChange`, `label`, `iconOnly`.
