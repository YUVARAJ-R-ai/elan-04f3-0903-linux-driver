# ELAN 04f3:0903 fingerprint driver for Linux

Makes the small ELAN fingerprint sensor **04f3:0903** usable with fprintd. It is a patch for libfprint 1.94.9, with a ready NixOS module.

**Is this your sensor?**

```bash
lsusb | grep 04f3:0903
```

> **Status: experimental.** The matching was measured with real touches played back through the driver. It hasn't been confirmed yet in daily use on an installed system.

## Why it needs a driver of its own

The sensor sees only about 4 x 4 mm of your finger (80 x 80 pixels). libfprint normally compares the points where ridges end or split, and wants about 10 of them. One touch here has 1 to 9, so it never recognises anybody.

This driver compares the **ridges themselves**. It saves 20 touches, lays a new touch over each of them, slides and turns it (up to 32 degrees), and measures how well the lines agree. From 0.66 on, it is your finger.

## How well it works

36 real touches of 3 fingers of one person, with 7 to 15 saved touches:

| | accepted |
|---|---|
| right finger, first touch | 23 of 36 |
| wrong finger | 0 of 180 (best score 0.59) |

So expect to touch it a second time now and then. All numbers come from one person, which is a small test.

## Security

A wrong finger may get in about **1 time in 500**. That is an estimate, not a measurement. It is fine for a lock screen at home. **Don't use it for `sudo`, and always keep the password.**

## Install on NixOS

```nix
{
  inputs.elan.url = "github:YUVARAJ-R-ai/elan-04f3-0903-linux-driver";
  # then, in your system's modules:
  #   inputs.elan.nixosModules.default
}
```

**Careful:** as soon as fprintd runs, NixOS accepts a finger everywhere, also for `sudo`. Turn it off where you don't want it:

```nix
security.pam.services.sudo.fprintAuth = false;
security.pam.services.login.fprintAuth = false;
```

## Install on other systems

Not tested there. Apply the patch to libfprint 1.94.9, build it, and install it in place of your system's version:

```bash
git clone --branch v1.94.9 https://gitlab.freedesktop.org/libfprint/libfprint && cd libfprint
patch -p1 < /path/to/elan-0903-own-matching.patch
meson setup build && ninja -C build
```

## Save your finger

```bash
fprintd-enroll -f right-index-finger    # 20 touches; move the finger a little each time
fprintd-verify                          # should say verify-match
```

Then try **another** finger with `fprintd-verify`. It must say `verify-no-match`.

If it refuses you too often, save the finger again and cover more of it: the tip, both sides, slightly turned.

## Test the driver yourself

- `sudo python3 finger-scan` takes 36 test scans in about three minutes.
- `replay/build` builds libfprint with a pretend sensor that plays those scans through the real driver. Its first lines explain how.

**The scans are pictures of your fingerprints.** They stay in `~/.local/state/os-rise/finger-scans`, readable only by you. Never upload them, and never attach them to an issue.

Found a wrong finger that got in, or a touch that never works? Please open an issue with the numbers only.

Tests: `python3 -m unittest discover -s tests`.

## Part of Enma

This is one part of [Enma](https://github.com/YUVARAJ-R-ai/enma-hyprland), a complete Hyprland desktop. Enma takes new versions from here once its own tests pass. Its other parts: [lock screen](https://github.com/YUVARAJ-R-ai/hyprland-horror-lockscreen), [dock and themes](https://github.com/YUVARAJ-R-ai/hyprland-animated-dock), [desktop control for AI agents](https://github.com/YUVARAJ-R-ai/hyprland-computer-use), [invisible desktop for tests](https://github.com/YUVARAJ-R-ai/headless-hyprland).

## Licence

LGPL 2.1 or later, like libfprint. See [LICENSE](LICENSE).
