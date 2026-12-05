# UsageMeter

How much of a storage quota is used: a label, "212 MB of 500 MB used" and a `Progress` bar, with what is left under it.

- At 90% it turns `warning` and says "Almost full · 24 MB left"; when full it turns `danger` and says what to do. The word always comes with the color and a `triangle-alert` icon.
- Use it where the quota matters: the Vault page head when the vault is in APM Cloud, and Settings, Account and sync.

Props: `used`, `quota` (bytes), `label`, `className`.
