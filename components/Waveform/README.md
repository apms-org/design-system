# Waveform

The bars of a recording: how loud it is over time.

- Draw only real data. Never fill it with made-up bars; use the `audio-lines` icon when there is no waveform.
- `progress` (0 to 1) colors what has played in `text`; the rest is `border-hover`.
- It stretches to its box. Around 140 bars suit a 720px player.
- It is a picture, hidden from screen readers. The control over it (`MediaPlayer`'s range input) carries the label.

Props: `peaks`, `progress`, `className`.
