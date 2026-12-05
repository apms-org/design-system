# PasswordInput

The master password field on the lock screen.

- The arrow is inert (`fill`) while empty and turns `primary` once a password is typed. Enter submits.
- Caps Lock is detected on every key press and shown as a `warning` hint.
- Pass `error` to show a `danger` line; change `shakeKey` to shake the field once.
- `busy` locks the field and spins the arrow while the key derives.
- `disabled` locks the field without a spinner, while a wait after wrong passwords runs. Show the time left under the field.
- Masked text is set in Geist Mono with wide tracking so its length reads at a glance.
- In a static prototype, `submitHref` makes the arrow a link to the next screen.

Props: `value`, `defaultValue`, `onChange`, `onSubmit`, `placeholder`, `error`, `invalid` (the `danger` border without the error line), `hint`, `busy`, `disabled`, `shakeKey`, `autoFocus`, `submitHref`, `label`, `id` (the input's id; one is made up when you leave it out).
