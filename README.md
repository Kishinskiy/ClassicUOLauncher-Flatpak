# ClassicUO Launcher Flatpak

Flatpak packaging for [ClassicUO Launcher](https://classicuo.org).

- App ID: `io.github.kishinskiy.ClassicUOLauncher`
- Runtime: `org.gnome.Platform//49`
- Architecture: `x86_64`
- Bundle: `ClassicUOLauncher.flatpak`

## What is included

- `ClassicUOLauncher` — official Linux x86_64 launcher binary;
- `RazorEnhanced 1.0.0.15` — bundled as a read-only payload and copied to the
  writable app data directory on first launch;
- desktop entry, AppStream metadata and icon.

Not included:

- the ClassicUO game client — the launcher downloads it itself;
- Ultima Online game files (`UOClassic`);
- user profiles, accounts and passwords.

## Install from a release

Download `ClassicUOLauncher.flatpak` from the
[latest release](https://github.com/Kishinskiy/ClassicUOLauncher-Flatpak/releases/latest)
and install it:

```bash
flatpak install --user --reinstall ./ClassicUOLauncher.flatpak
flatpak run io.github.kishinskiy.ClassicUOLauncher
```

The GNOME runtime is required:

```bash
flatpak install flathub org.gnome.Platform//49
```

## Build locally

Requirements:

- `flatpak`
- `flatpak-builder`
- Flathub remote
- `org.gnome.Platform//49` and `org.gnome.Sdk//49`

```bash
flatpak install flathub org.gnome.Platform//49 org.gnome.Sdk//49

flatpak-builder --user --install --force-clean \
  --repo=repo build-dir \
  io.github.kishinskiy.ClassicUOLauncher.yml

flatpak build-bundle repo ClassicUOLauncher.flatpak \
  io.github.kishinskiy.ClassicUOLauncher master
```

## First launch

The launcher runs from a writable copy:

```text
~/.var/app/io.github.kishinskiy.ClassicUOLauncher/data/ClassicUOLauncher/ClassicUOLauncher
```

The ClassicUO client is downloaded next to it:

```text
~/.var/app/io.github.kishinskiy.ClassicUOLauncher/data/ClassicUOLauncher/ClassicUO
```

RazorEnhanced is copied to:

```text
~/.var/app/io.github.kishinskiy.ClassicUOLauncher/data/ClassicUOLauncher/RazorEnhanced
```

## Profile configuration

Create a profile in the launcher and set:

- **ClassicUO path**:

  ```text
  /home/USER/.var/app/io.github.kishinskiy.ClassicUOLauncher/data/ClassicUOLauncher/ClassicUO
  ```

- **UO path** — the directory with your Ultima Online files.

- **Plugin** — only if you use RazorEnhanced:

  ```text
  /home/USER/.var/app/io.github.kishinskiy.ClassicUOLauncher/data/ClassicUOLauncher/RazorEnhanced/RazorEnhanced.exe
  ```

The manifest includes `--filesystem=home`, so the file dialog can access UO files
anywhere in the user's home directory.

## Updates

- The ClassicUO client updates itself inside the writable app data directory.
- The launcher updates itself inside the writable app data directory.
- Updating the Flatpak package replaces the launcher copy with the version from
  the new bundle.
- To update RazorEnhanced, change the archive URL, `sha256` and `RAZOR_VERSION`
  in `classicuo-launcher.sh`.

## Flatpak/Flathub status

This repository is ready to build and publish a standalone `.flatpak` bundle.

For Flathub submission, note:

- the upstream launcher is currently distributed as a prebuilt binary, while
  Flathub generally requires applications to be built from source;
- the app ID is personal (`io.github.kishinskiy.ClassicUOLauncher`), not the
  upstream `com.classicuo.launcher`;
- RazorEnhanced is GPL-3.0-or-later and is bundled as a separate application
  payload, not linked into the launcher;
- only x86_64 is supported (`flathub.json`).

If upstream publishes buildable launcher sources, the manifest can be switched
from the prebuilt file source to a source build.

## CI

The GitHub Actions workflow builds the Flatpak, uploads it as an artifact and
attaches it to a release when a `v*` tag is pushed.

## License

The packaging files in this repository are released under CC0-1.0.

Bundled components:

- ClassicUO — BSD-2-Clause;
- RazorEnhanced — GPL-3.0-or-later.

Ultima Online game data is proprietary and is not distributed here.
