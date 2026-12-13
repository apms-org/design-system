# ItemRow

One item in the list: tile, title, subtitle, time and flags.

- 56px tall, `radius-md`, inset 8px from the pane edge. The selected row takes `fill-active`.
- The tile is an `ItemIcon`. Pass `src` with the site's logo for a login; it falls back to the monogram or `icon` when the image fails. A login with several websites takes the logo of the first one APM can fetch, so `localhost` and IP addresses are skipped.
- Subtitle is the thing you would look for: the username, the masked card number, the key fingerprint. Set `mono` for machine values.
- Flags on the right: a `warning` triangle for Watchtower issues, a filled star for favorites.
- Arrow keys move the selection; the list scrolls to keep it in view.

- `selected` marks a row that is part of a multiple selection. It takes `fill-active`, like the open item, and adjacent selected rows join into one block with square inner corners.
- `checked` (true or false) swaps the tile for a checkbox while several items are selected, so a click adds or removes the row. Leave it out to show the tile. Other props (`data-*`, `style`, `onContextMenu`, `onDoubleClick`) pass through to the row's button.

Props: `title`, `subtitle`, `letter`, `icon`, `src`, `time`, `favorite`, `alert` (`warning`, `danger`), `mono`, `active`, `selected`, `checked`, `solid`, `onClick`, `href`, `className`.
