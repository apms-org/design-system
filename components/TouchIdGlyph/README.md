# TouchIdGlyph

The Touch ID fingerprint that answers a touch: a band of light sweeps up the ridges, they fade, and a `success` ring and check draw in.

- It is Apple's SF Symbols `touchid` glyph at light weight, in the system's pink gradient. Never redraw or recolor it; the pink is how people recognize Touch ID.
- Drive it through the ref: `scan()` after a recognized finger, `tick()` when the request is approved another way (a click or Space), `fail()` after a wrong finger, `dim(true)` once Touch ID gives up after 3 tries, `reset()` to start over. `scan`, `tick` and `fail` resolve `true` when they finish and `false` when a newer call or an unmount cut them short.
- A wrong finger flashes the ridges `danger` and shakes them with the same 420ms damped shake as a wrong password. Pair it with a caption that says what to do: "Not recognized. Try again.", then "Too many tries. Use the buttons."
- `native` hides the ridges where the app draws the system glyph over them, so a fingerprint is never drawn twice; the ring, check and shake still play. `ridges={false}` draws only the ring and check, for a request approved without Touch ID.
- `el` on the ref is the glyph's box, for placing the system glyph over it.
- With reduced motion every step is instant: the check appears, and a wrong finger turns the ridges `danger` for 700ms.

Props: `size` (60), `ridges`, `native`, `label`, `className`, `style`. Ref: `scan()`, `tick()`, `fail()`, `dim(on)`, `reset()`, `el`.
