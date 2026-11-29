# Menu

A list of actions attached to a trigger: the item "More" menu, sort options, context menus.

- Group with `separator`, label groups with `section`, put destructive actions last with `danger`.
- Show shortcuts with `kbd`. Arrow keys move, Enter selects, Esc closes. Choosing an item or pressing Esc puts focus back on the trigger.
- `media` leads an item with any 16px node, such as an app's logo. With `checked`, a check then sits at the end of the row.
- Set `maxHeight` on long lists; the panel scrolls and opens on the checked item.
- `MenuList` renders the panel alone (context menus, previews).

Props: `trigger`, `items` (`{label, icon, media, kbd, hint, checked, danger, disabled, onSelect}`, `{separator}`, `{section}`), `align`, `side`, `width`, `maxHeight`.
