# LockGate

What the Vault shows in place of its files while its lock is closed, like the Hidden album in Photos: one lock tile, a title, a line, then the way in.

- `mode="master"` offers Touch ID (`TouchIdButton`, when `touchId` is set) and the master password. `mode="password"` asks only for the Vault's own password.
- A wrong password shakes the field (`shakeKey`) and shows `error`, as on the lock screen.
- `footnote` is one quiet line under the form, for the honest fact about the lock: it hides files, it does not encrypt them again.

Props: `title`, `description`, `mode`, `touchId`, `scanning`, `touchLabel`, `scanLabel`, `onTouchId`, `onSubmit`, `busy`, `error`, `shakeKey`, `placeholder`, `footnote`, `className`.
