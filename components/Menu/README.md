# Menu

A list of actions attached to a trigger: the item "More" menu, sort options, context menus.

- Group with `separator`, label groups with `section`, put destructive actions last with `danger`.
- Show shortcuts with `kbd`. Arrow keys move, Enter selects, Esc closes. Choosing an item or pressing Esc puts focus back on the trigger.
- `media` or `icon` leads an item. With `checked` as well, the check sits at the end of the row, as in a Sort by menu with an icon per option.
- Only one item is highlighted at a time: the pointer moves keyboard focus, so the item that was focused when the menu opened never stays lit next to the one under the pointer.
- Set `maxHeight` on long lists; the panel scrolls and opens on the checked item.
- `MenuList` renders the panel alone (context menus, previews).

Props: `trigger`, `items` (`{label, icon, media, kbd, hint, checked, danger, disabled, submenu, onSelect}`, `{separator}`, `{section}`; `submenu` only draws a chevron at the end), `align`, `side`, `width`, `maxHeight`, `open` and `onOpenChange` (control it from outside, as the More menu in `SegmentedControl` does; without `open` it opens and closes itself), `label` (names the menu for screen readers).
