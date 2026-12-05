# OtpInput

Six boxes for a code sent by email: verifying a recovery email, signing in to APM Sync with an emailed code, confirming an account.

- The boxes split 3 and 3, like a one-time code reads: `481 062`. Typing a digit moves on, Backspace moves back, the arrow keys move between boxes, and pasting a code fills them all.
- Verify as soon as the sixth digit lands. Pass `invalid` when the code is wrong: the boxes turn `danger` and shake once, and the error goes in a `Hint` under them.
- Put a line above it that says where the code went and how long it lasts: "APM sent a 6-digit code to maya@example.com. It expires in 15 minutes."
- `label` names the group for screen readers ("Verification code"); each box reads "Digit 1" to "Digit 6".

Props: `length` (6), `value`, `onChange` (gets the whole code), `invalid`, `autoFocus`, `disabled`, `label`, `className`.
