# ListGroup

One group of rows in a list pane, under a sticky header that names the group and counts its rows: "Today 3", "This week 6".

- The header sticks to the top of the scrolling list on a translucent `bg` with a blur, so rows pass under it. The next group's header takes its place.
- Put `ItemRow`s inside. They sit 1px apart and rise in 16ms after each other when the list changes, the first ten only.
- Group by recency or by the sort the person picked. Name groups in sentence case.

Props: `label`, `count`, `children`, `className`.
