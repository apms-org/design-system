# Wizard

A flow that owns the window, one step at a time: creating a vault (Password, Security, Spaces, Unlock, Create, Recovery).

- The steps run down a 264px `bg-subtle` rail under the app icon, joined by a hairline. Finished steps show a `success` check and take you back when clicked; the current step is raised on `surface`; steps ahead are quiet and can't be clicked. Mark a step `optional` to show "Optional" beside it, and `disabled` to stop going back to it (after the vault is created).
- The step's body sits in a 664px column: "Step 2 of 6" in `mono-small`, a `title-1`, one line under it, then the content. Each new step rises into place.
- The foot stays at the bottom of the window on a blurred `bg`: Cancel or Back in `footerStart`, the next step in `footer` with the one `primary` button ("Continue", "Create vault", "Finish").
- `note` adds a quiet line at the bottom of the rail with an icon: "Everything stays on this Mac."
- `complete` marks every step done and centers a finish: a `success` badge, the title, the line and your next actions as `children`. The foot and the note go away.
- Under 860px the rail becomes a strip of numbered dots above the body, with only the current step's name; under 560px the side padding tightens.
- The rail is the window's drag region; its steps are not.

Props: `steps` (strings or `{value, label, optional, disabled}`), `value`, `onStep`, `complete`, `brand`, `note`, `noteIcon`, `title`, `description`, `count` (a custom "Step n of N", or `false`), `footer`, `footerStart`, `bodyKey`, `label`, `children`, `className`.
