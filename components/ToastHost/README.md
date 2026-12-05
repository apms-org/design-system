# ToastHost

Where a `Toast` appears. It holds one toast at a time, replaces it when a new one arrives, and clears it after its duration unless it counts down.

- Mount one host per window and keep the toast in your own state: `{key, title, description, tone, icon, countdown, duration, action}`. A new `key` replaces the current toast.
- A toast clears after `duration` (2.4s by default). One with `countdown` stays until its ring runs out, like "Copied password · Clears in 30s".
- `placement="bottom"` centers it 24px above the bottom of the window (the app). `"bottom-end"` puts a 340px toast in the bottom-right corner (a full tab, like the extension's options page). `"contained"` stretches it across the nearest positioned ancestor, 12px from each side (the toolbar popup).
- Set `--apm-toast-bottom` on an ancestor to lift it over a footer.
- The host is a polite live region, so screen readers hear each toast once.

Props: `toast`, `onClear` (called with the toast's key), `placement`, `className`.
