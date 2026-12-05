# SideNav

A list of sections down the side of a page, the way Settings works: the page title in the titlebar row, a search that filters the sections, then groups of `NavItem`s that scroll on their own.

- 232px wide in the page grid, on `bg-subtle` with a hairline on its right. The title row is the window's drag region on the desktop.
- Group sections with `SideNavGroup`; its `label` is an `Overline` ("Vault", "App", "Connections", "Data"). A group without a label sits at the end, like About.
- `search` is a small `SearchField` ("Find a setting"). When nothing matches, pass `empty` with the reason: "No settings match "tou"".
- On a narrow window the app can turn it into one scrolling row of tabs by hiding the title, search and group labels.

Props: `title`, `search`, `children`, `empty`, `label` (the landmark name; defaults to the title), `className`. SideNavGroup props: `label`, `children`, `className`.
