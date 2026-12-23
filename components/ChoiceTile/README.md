# ChoiceTile

A large, labelled option you pick one of: where an import comes from, or which format to export.

- Put tiles in a `ChoiceGroup`, which makes them one radio group. Arrow keys move between tiles and pick them.
- Title the tile with the product or format name. Say in `description` what you get or how to get it ("Tools > Export vault > .json. Passkeys come along.").
- Put capabilities in `meta` as small badges (Passkeys, Encrypted, Files).
- Use `tile` for a monogram tile or `icon` for a type icon, never a third-party logo. `leading` takes any other lead, such as a space's color dot.
- `variant="list"` stacks full-width options in one column with the radio on the right: encryption levels, where to move an item. Add `compact` for one-line rows, and `badge` after the title for "Recommended" or "Custom".
- `arrow` turns a tile into a link to the next step (Welcome: "Create a new vault"). It shows a chevron instead of the radio and is not part of a radio group.
- `variant="card"` is a large action card with no radio, for a page of next steps (Settings, Import and export: Import, Export, Compare). The icon sits in a framed tile, `meta` drops to the bottom as a quiet line, and it lifts a little on hover.
- `variant="media"` puts a picture above a one-line title, for choices you recognise by sight: appearance modes and themes. Pass the picture as `media`; `description` sits at the right end of the title line. The selected tile gets an accent ring and a check before its title.
- `footer` holds controls of the tile's own, such as a `Command` or a More menu. The tile then becomes a block with a full-size button behind its content, so the footer's buttons stay separate from picking the tile. On a `media` tile the footer replaces `description`.
- Set the number of columns in a `ChoiceGroup` with `columns`, or with the `--cols` custom property from CSS.
- Put the one fact people compare in `trailing` ("Unlocks in about 1s"), so it lines up down the list. Keep raw parameters out of the tile; put them in a `Disclosure` below the group.

Props: `value`, `icon`, `tile` (`ItemIcon` props), `leading`, `media`, `title`, `badge`, `description`, `meta`, `trailing`, `footer`, `children`, `selected`, `disabled`, `arrow`, `variant` (`tile`, `list`, `card` or `media`), `compact`, `onSelect`, `onClick` (the same as `onSelect`; inside a `ChoiceGroup` either one replaces the group's `onChange` for that tile). ChoiceGroup props: `value`, `onChange`, `label`, `columns`, `compact`.
