# MediaPlayer

Video and audio with APM's own controls. `MediaViewer` uses it for both.

- One bar under the picture, never over it: back 10 seconds, play, forward 10 seconds, the time, the scrubber, the length, speed and volume. The play button is the view's `primary`.
- The scrubber fills with `text` up to the playhead and a lighter shade up to what has loaded.
- For audio, `peaks` (0 to 1 each) draws the `Waveform` as the scrubber: click or drag anywhere on it. Without peaks it shows the `audio-lines` icon and the plain scrubber.
- Volume and speed (0.5× to 2×) carry over to the next file while the app runs.
- `poster` stands in until the first frame. `onMeta({width, height, duration})` fires once the file says what it is.

Props: `kind`, `src`, `poster`, `name`, `peaks`, `autoPlay`, `onMeta`, `onError`, `className`.
