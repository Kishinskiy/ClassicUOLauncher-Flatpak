# Changelog

## 0.1.0 — 2026-12-02

First public Flatpak release.

### Included

- ClassicUO Launcher (official Linux x86_64 build);
- RazorEnhanced 1.0.0.15, copied to the writable app data directory on first
  launch;
- desktop entry, AppStream metadata and icon.

### Notes

- The ClassicUO client is downloaded by the launcher on first run.
- Ultima Online game files and user profiles are not bundled.
- The launcher runs from a writable copy in
  `~/.var/app/io.github.kishinskiy.ClassicUOLauncher/data/ClassicUOLauncher`
  because `/app` is read-only.
