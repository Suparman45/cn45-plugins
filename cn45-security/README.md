# CN45 Security (Noctalia v5 plugin)

Needs Noctalia >= 5.4.0 (plugin API 43).

Arch/CachyOS hardening, scanning and maintenance from a Noctalia panel (pkexec).

## Features

- **Hardening** profiles: Gaming (keeps Steam ports) and Ultra (strictest).
- **Scan**: Quick (rkhunter + ClamAV), Full (AIDE + quarantine), AIDE file
  integrity, Audit (Lynis report), and AUR scan (`aurmc`, no root).
- **Maintenance**: Optimize (cache, orphans, logs), Fix DB Lock (`db.lck`),
  and Install Tools (security packages).
- Live command output with completion notifications; closing the panel does not
  stop a running task.

## Open / close
The panel takes keyboard focus as soon as it opens. Close it with any of:

- `Esc`
- clicking outside the panel
- the X button
- a compositor keybind (below)

Closing the panel does not stop a running task. Output is kept, a notification
is sent when it finishes, and reopening the panel shows the log again.

## Hyprland keybinds

Hyprland Lua config:

    hl.bind("SUPER + SHIFT + Z", hl.dsp.exec_cmd("noctalia msg panel-toggle suparman45/cn45-security:panel"))
    hl.bind("SUPER + SHIFT + X", hl.dsp.exec_cmd("noctalia msg panel-close suparman45/cn45-security:panel"))

hyprlang (`hyprland.conf`):

    bind = SUPER SHIFT, Z, exec, noctalia msg panel-toggle suparman45/cn45-security:panel
    bind = SUPER SHIFT, X, exec, noctalia msg panel-close suparman45/cn45-security:panel

`panel-toggle` alone is enough to open and close. `panel-open` and `panel-close`
are there if you want separate keys. Placement, position and layer can be changed
in Settings > Plugins (gear icon).

## Uninstall

Remove the plugin from **Settings → Plugins**. Uninstalling does not revert
hardening (sysctl, ufw, ssh, audit).

## Notes
- Do not restart Noctalia while a task is running.
- Full Scan quarantine: `/var/lib/cn45/quarantine`. Quick Scan never moves files.
- AppArmor needs an `lsm=` kernel parameter that includes `apparmor`.
