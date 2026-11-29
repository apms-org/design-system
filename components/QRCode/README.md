# QRCode

A QR code for a phone camera to read, drawn as one SVG path. APM uses it to link a new device to an APM account: the code holds the link payload (`apm-link:1:…`) and nothing secret beyond a single-use, 10 minute code.

- Always show the same value as text next to it, with a copy button. A desktop can't scan, and a code that can't be read has to be typed.
- Keep the expiry beside it and replace the code when it runs out. Never leave an expired code on screen.
- The plate is white with dark modules in both themes. Cameras read inverted codes poorly, so the code never follows the theme; the 1px `border` ring keeps the plate from floating on light grounds.
- The 4-module quiet zone is inside `size`. Use 184px in dialogs and at least 160px anywhere a phone has to read it.
- `level` defaults to `M` (15% recovery), which reads well from a screen. Use `L` only for very long values.
- The encoder is built in (`APM.qr(text, level)`, byte mode, versions 1 to 40), a trimmed port of Project Nayuki's MIT QR Code generator. It makes no network call and has no dependency.

Props: `value`, `size`, `level` (`L`, `M`, `Q`, `H`), `label`, `className`, `style`.
