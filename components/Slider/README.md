# Slider

A continuous numeric choice with a live result, such as password length.

- Always show the current value next to it: `readout` puts it on the right in `mono` tabular numerals, as wide as its longest value so the track never moves while dragging. Pass a function to format it (`(v) => v + " MiB"`). The filled part is `primary`.
- `title` adds the visible label on the left ("Length"); add `description` for a second line under it ("People who each hold a share"), which sets the label column to 160px and the readout to at least 72px so stacked sliders line up. `label` stays the accessible name.

Props: `value`, `defaultValue`, `min`, `max`, `step`, `onChange`, `label`, `title`, `description`, `readout`, `id`, `className`.
