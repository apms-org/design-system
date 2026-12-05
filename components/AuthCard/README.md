# AuthCard

The raised card that holds a form on an auth screen: the vault file to open, the recovery steps, the sign-in fields.

- It follows an `AuthHead` with `icon` inside a `wide` `AuthFrame`, 24px below the head, with 16px between its rows.
- `footerStart` holds the way back ("Back", "Back to unlock") and `footer` the next step, `primary` last ("Choose vault file", "Continue", "Sign in"). A hairline separates the foot from the form.
- `as="form"` with `onSubmit` makes Enter submit it; give the primary button `type="submit"`.
- Errors for the whole card go in a `Hint` with `tone="danger"` just above the foot.

Props: `children`, `footer`, `footerStart`, `as`, `onSubmit`, `className`.
