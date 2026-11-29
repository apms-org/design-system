# ApprovalSheet

The prompt APM shows over every window and Space when an AI agent asks to change the vault. Touch ID or a click approves it; nothing the agent sends can.

- The title names the client and the change: "Claude Code wants to add “Postmark server token”", "wants to change", "wants to delete". The subtitle says where it lands or how to undo it: "A new API key in Work.", "You can undo this in History."
- `meta` is the fine print, joined with middots: "via `pm mcp serve` · token `claude-code` · expires in 14:52". Put commands and tokens in `code`, and keep the countdown live.
- The item card shows what will change: the item's type icon, name and type, then one row per field. Secrets are masked and set in mono with `secret`; a field the request replaces carries a `warning` badge ("Changed").
- `touch` holds a `TouchIdGlyph` when Touch ID is ready, with the caption "Touch ID to approve" ("Touch ID to delete" for a delete). Without Touch ID, leave `touch` empty, make the caption the key hint ("Press Space to approve · Esc to reject", each key a `Kbd`), and give Approve `approveKbd="Space"`.
- `captionTone` colors the caption: `ok` for "Approved", `err` for "Not recognized. Try again." and "Too many tries. Use the buttons."
- Reject and Approve are always there. A delete uses `approveTone="danger"` and the label "Delete". The close button rejects unless you pass `onClose`.
- When a request needs Touch ID (the assistant setting "Approve with Touch ID only"), pass `approveDisabled` and `approveHint="Touch ID required"`: Approve stays visible but can't be clicked, the hint sits beside it, and the page ignores Space. Reject and Esc still work.
- The page owns the keys: Esc rejects, and Space approves when there is no Touch ID. `busy` ignores clicks while a decision is on its way without changing the look, so the check can play; `leaving` plays the 280ms exit.
- The sheet is 400px wide and enters with a 10px drop over `dur-slow`. It carries its own deep shadow because nothing dims the screen behind it. With reduced motion it appears and leaves at once.

Props: `title`, `subtitle`, `meta`, `item` (`icon`, `name`, `type`), `rows` (`label`, `value`, `secret`, `badge`; a row without `value` is a full-width line with a check, for lists like an assistant's access), `touch`, `caption`, `captionTone` (`neutral`, `ok`, `err`), `approveLabel`, `approveTone` (`primary`, `danger`), `approveKbd`, `approveDisabled`, `approveHint`, `rejectLabel`, `rejectKbd`, `onApprove`, `onReject`, `onClose`, `busy`, `leaving`, `className`.
