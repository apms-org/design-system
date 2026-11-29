# FixStep

One thing to do in a list of fixes: a numbered head with the fix and the points it brings back, one sentence on why, the problems it clears, and the buttons that start it. Watchtower's drawer is a stack of these.

- Group problems by the fix that clears them, so a password that is guessable, breached and reused is one "Change the password" step, not three.
- Number the steps in order of points regained, biggest first. Step 1 is `primary`: its number is filled and its first button is the view's one `primary` button. Every other step's first button is `secondary`.
- Titles name the job, verb first: "Change the password", "Turn on two-factor", "Renew it". The impact on the right is the only number on the step.
- `why` is one sentence. Leave it out when the problem's own detail already says it.
- Put the problems in a `ProblemList` of `ProblemRow`s as the step's children. Extra fixes follow the first button as `secondary`, and links that only open a website ("Open github.com") are `ghost`.
- Stack steps in a column 20px apart, as the `Drawer` body does; a hairline separates each step from the one above.

Props: `n`, `title`, `impact`, `why`, `primary`, `actions`, `children`.
