# MediaTile

One file of the Vault: a picture with its name under it in a grid, or a row with columns in a list.

- A photo or video keeps its own shape (`ratio`, width over height, held between 0.62 and 2.4), so a scan is never cropped to a blank square. Without `ratio` the tile measures the thumbnail once it loads.
- The name and one line of facts ("JPG · 171 KB") are always under the picture, never on it.
- A video carries a play badge with its length in the bottom-left corner.
- A recording shows its real waveform. Its `thumb` is a white-on-black picture used as a mask, so it takes the theme's ink. Without one it shows the `audio-lines` icon.
- A file with its own password is `locked`: a square with a lock, and a small lock before its facts. pm keeps no thumbnail for it.
- `onSelect` adds a check circle that shows on hover. ⌘-click and Shift-click select too; the event is passed on, so the grid's owner can take a range. While `selecting`, every check shows and a click toggles instead of opening. A selected tile insets its picture inside an `accent` ring.
- `menu` sits in the top-right corner on hover: an ellipsis `IconButton` in a `Menu`. `onContextMenu` opens the same actions at the pointer.
- `view="list"` draws a row: thumbnail, name, Length, Type, Size and Added.
- Enter or Space opens the file. Put tiles in a `MediaGrid` for arrow-key movement.

Props: `view`, `type`, `name`, `thumb`, `ratio`, `locked`, `duration`, `size`, `kind`, `added`, `detail`, `selected`, `selecting`, `onSelect`, `onOpen`, `onContextMenu`, `menu`, `className`, `style`.
