# Changelog

## 1.0.0

Initial release.

- Hardening profiles: Gaming (keeps Steam ports) and Ultra (strictest).
- Scan actions: Quick (rkhunter + ClamAV), Full (AIDE + quarantine), AIDE file
  integrity, Audit (Lynis report), and AUR scan (`aurmc`, no root).
- Maintenance actions: Optimize (cache, orphans, logs), Fix DB Lock
  (`db.lck`), and Install Tools (security packages).
- Noctalia panel with keyboard focus, confirmation prompts, live command
  output, and completion notifications; closing the panel does not stop a
  running task.
- Open/close the panel with `Esc`, outside click, the X button, IPC commands,
  or Hyprland keybinds.
- Configurable panel placement, position, and layer from Settings > Plugins.
- Quick Scan never moves files; Full Scan quarantines to
  `/var/lib/cn45/quarantine`.
- Uninstalling does not revert hardening (sysctl, ufw, ssh, audit).
