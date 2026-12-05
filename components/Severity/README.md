# Severity

How serious a finding or an event is, as an icon and a word. Watchtower and Activity use it on every row.

- `critical` is `danger`, `high` is `warning`, `medium` is a `warning` outline and `low` is neutral. The tone always travels with an icon and a word.
- On a row, label the chip with the kind of problem ("Reused", "Expiring"). Screen readers hear the level first ("High: Reused").
- Leave out `children` to show the level's own name, for example next to an activity event.
- `plain` drops the pill and keeps the colored icon and word, for a severity column inside a list such as `ProblemRow`. Medium and high share `warning` there and differ by icon and word.

Props: `level` (`critical`, `high`, `medium`, `low`), `icon`, `size` (`sm`, `md`), `plain`, `children` (the kind of problem; leave it out to show the level's name).
