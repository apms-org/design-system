# KeyDerivation

Shows the key being derived from the master password, with the real KDF named in `mono-small`: "Deriving key" and "Argon2id · t=5 · 256 MiB · p=4".

- Without `value` a 2px `text` bar fills once over `duration` (900ms by default), matched to the profile's unlock time. That is the lock screen and re-encrypting the vault.
- With `value` (0 to 100) the bar follows real progress, for creating a vault. Change the title when it ends: "Vault created".
- `framed` puts it on a `bg-subtle` panel with a hairline, inside a setup step.
- The detail line ends in an ellipsis when it does not fit; the title never does.

Props: `title`, `detail`, `value`, `duration`, `framed`, `className`.
