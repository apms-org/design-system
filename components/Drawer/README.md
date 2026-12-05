# Drawer

A full-height panel attached to the right edge of the window, over a scrim, for the details of one thing while the list stays in view. Watchtower opens one for an item's problems.

- Use it to explain and act on one row of a list: what is wrong and how to fix it. For a decision that blocks everything else use `Dialog`.
- It runs the full height of the window with square corners. A 1px `border-strong` left edge, not a shadow, sets it apart from the dimmed page: it is a pane, not a floating object.
- The head names the subject: its tile, the title on the `title-2` scale and one line of context ("Login · Default · github.com"). Pass `src` so the tile shows the site's logo through `ItemIcon`, exactly like the row it opened from; `icon` alone draws a plain icon tile.
- Icon buttons for the subject, such as Open item, go in `actions` beside Close. `meta` and `metaEnd` add one summary line under the title ("5 problems, 3 fixes" and "Fixing all of them: +11"), the only total in the drawer.
- Put each action next to the thing it fixes, not in a foot. When the body is a list of fixes, the main action is the first fix's button, the view's one `primary` (see `FixStep`), and the drawer has no foot. Keep `footer` for a drawer whose one action covers all of it.
- Focus moves into the drawer when it opens, to the element marked `data-autofocus` or else the first button in the body, and returns to the row when it closes. Tab stays inside, Esc and the scrim close it.
- One drawer at a time. Switching to another item replaces the content instead of stacking a second drawer.

Props: `open`, `onClose`, `title`, `description`, `icon`, `tone`, `src`, `name`, `actions`, `meta`, `metaEnd`, `width`, `footer`, `footerStart`, `children` (the body, which scrolls), `layer`, `bodyClassName` (a class on the body), `autoFocus` (default true; `false` leaves focus where it was when the drawer opens, and doesn't move it back on close).
