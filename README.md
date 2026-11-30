# cosmic-lockscreen-mac

A macOS-style lock screen for the COSMIC desktop (Pop!_OS 24.04).

- Full-screen wallpaper, no panel or box: just a big centred clock and date
- Round avatar and name at the bottom, nothing else
- **No password box until you type.** The field is focused but invisible; the first keystroke reveals a frosted pill, clearing it hides it again
- One quiet status line: spinner, wrong password, or Caps Lock
- Network and battery in the top-right corner; keyboard, layout and suspend in the bottom-right

Pairs well with a parallel fingerprint unlock (touch the sensor at any time while typing).

## Install

```sh
curl -fsSLO https://raw.githubusercontent.com/cityji/cosmic-lockscreen-mac/main/lockscreen-mac
chmod +x lockscreen-mac && ./lockscreen-mac install
```

Undo with `./lockscreen-mac revert`. The installer uses `dpkg-divert`, so a Pop!_OS update of `cosmic-greeter` lands beside this build instead of overwriting it; rebuild after major COSMIC updates.

Only the lock screen (`src/locker.rs`) changes. The login greeter is untouched.

The prebuilt binary lives in `dist/` with its SHA-256; the installer verifies it.

## Build from source

```sh
./build.sh          # clones pop-os/cosmic-greeter at 20af063, applies the patch, builds
./lockscreen-mac install ./cosmic-greeter-mac
```

Built against cosmic-greeter 1.11.0 (commit `20af063`), glibc 2.39.

## License

GPL-3.0, same as cosmic-greeter.
