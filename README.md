# T3 Code config

My personal setup for T3 Code (unofficial; not affiliated with T3 Tools, Inc.).

- `themes/`: Gruvbox Material (current; threads sidebar moved to the right with CSS), Aurora, Neon Horizon
- `settings.json`: default model, theme, provider instances
- `client-settings.json`: fonts, diff, browser, voice, and UI preferences
- `desktop-settings.json`: desktop app options
- `keybindings.json`: custom shortcuts

No secrets, databases, logs, attachments, or machine-specific values (devices, window position, network exposure) are stored here; `backup.sh` strips them.

`./backup.sh` copies the live config in, then commits and pushes.
`./restore.sh` merges it into `~/.t3/userdata` (quit T3 Code first).
Project icons live in T3 Code's database, so they are not included.

## Sidebar on the right

`themes/gruvbox-material.json` moves the threads sidebar to the right with theme CSS only (see the
`/* layout: ... */` and `/* right-side sidebar ... */` blocks), which you can copy into any theme's `css`.
Upvote the request for a real setting: https://github.com/pingdotgg/t3code/discussions/50082
