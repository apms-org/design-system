# EventRow

Something that happened to the vault and may need a look: wrong passwords, a new device, an assistant reading more than usual. Watchtower lists them under Activity.

- The title says what happened with the number that matters ("4 wrong passwords before this unlock"). The body says where and when, in plain words.
- `time` is relative ("2h", "Tue") and `source` names where it came from ("pm", "This app", "Claude").
- Put one action on the right, usually "This was me". Once acknowledged the row goes quiet but stays in the list.
- Never color alone: the icon and the `Severity` word carry the level.

Props: `severity`, `icon`, `title`, `body`, `time`, `source`, `acknowledged`, `action`.
