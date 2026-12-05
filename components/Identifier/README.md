# Identifier

The name pm uses for an item, `space:type:name`, as a small mono chip. Clicking it copies the identifier.

- The space is `accent`, the separators `text-disabled`, the name `text` at medium weight. It truncates the name, never the space or type.
- The cursor is `copy`. Do the copying in `onClick` and confirm it with a `Toast` ("Identifier copied").
- It sits on the last line of an `ItemHero`, before the `Command` that fetches the item.

Props: `space`, `type`, `name`, `onClick`, `title` (the tooltip), `className`.
