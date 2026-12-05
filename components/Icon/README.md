# Icon

A Lucide icon by name, drawn at 16px with a 1.75 stroke in `currentColor`.

- Sizes: 14 in badges and captions, 16 by default, 20 in empty states and the lock field.
- Resting icons take `text-tertiary`; active ones `text`; status icons their status color.
- Pass `label` only when the icon carries meaning on its own; otherwise it is hidden from assistive tech.
- `mcp` is not Lucide: it is the Model Context Protocol mark, redrawn as strokes from the official logo (also in Simple Icons as `modelcontextprotocol`, CC0). It keeps the mark's own 1.5 stroke, so `strokeWidth` doesn't change it. Use it for Settings, MCP and nothing else.
- `APM.icons` lists every available name. Type icons, one per item type (the root README maps each to its type): `globe`, `timer`, `sticky-note`, `wifi`, `id-card`, `heart-pulse`, `plane`, `contact`, `user-round`, `life-buoy`, `key-round`, `ticket`, `key-square`, `server`, `cloud`, `ship-wheel`, `container`, `workflow`, `file-key`, `credit-card`, `award`, `scale`, `file-lock-2`, `image`, `music`, `video`.

Props: `name`, `size`, `strokeWidth`, `filled`, `label`.
