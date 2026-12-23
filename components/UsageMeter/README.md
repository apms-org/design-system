# UsageMeter

How much of a storage quota is used: a label, "212 MB of 500 MB used" and a `Progress` bar, with what is left under it.

- At 90% it turns `warning` and says "Almost full · 24 MB left"; when full it turns `danger` and says what to do. The word always comes with the color and a `triangle-alert` icon.
- `layout="inline"` is one line, a short bar and then the words, for under a page title. The word for almost full or full joins it; what is left does not show until then.
- Use it where the quota matters: under the Vault's title when the vault is in APM Cloud (`inline`), and Settings, Account and sync. A vault without an account has no quota, so say how many files it holds instead.

Props: `used`, `quota` (bytes), `label`, `layout` (`block`, `inline`), `className`.
