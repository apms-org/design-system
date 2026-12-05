# PaneBar

The title bar of a pane: one `--titlebar` (48px) row with the pane's breadcrumbs on the left and its actions on the right. On the desktop it doubles as the window's drag region.

- Put a `Breadcrumbs` first (it grows to fill the row), then the actions in a group of their own. Icon buttons sit 2px apart; split groups with a hairline.
- An empty bar keeps the pane's top edge in line with its neighbours when nothing is selected.
- Padding is 24px on the left so the breadcrumbs line up with the pane content, 12px on the right for the buttons.

Props: `children`, `className`.
