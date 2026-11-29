# Sparkline

A small line that shows where a number has been. Watchtower draws the vault score over the last days next to the score.

- Show it only with 2 points or more; with fewer it renders nothing.
- Put the current number beside it in text. The line shows direction, never the value itself.
- Give it a `label` that says what changed ("Score went from 62 to 81 in 30 days"), or leave it out when the text next to it already says so.
- `tone` follows the number it sits next to. Pin `min` and `max` (0 and 100 for a score) so small changes don't look dramatic.

Props: `values`, `min`, `max`, `width`, `height`, `stroke`, `tone`, `label`.
