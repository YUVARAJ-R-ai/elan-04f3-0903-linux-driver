# ELAN 04f3:0903 on Linux

A driver for this small fingerprint sensor, as a patch for libfprint. Check yours with `lsusb | grep 04f3:0903`.

**Why:** the sensor sees only about 4 x 4 mm. libfprint looks for points where ridges end or split and needs about 10; one touch here has 1 to 9. So it never recognises anybody.

**How:** it lays the ridges themselves over 20 saved touches, sliding and turning up to 32 degrees, and wants an agreement of 0.66.

**Measured** by replaying 36 real touches of 3 fingers of one person, with 7 to 15 saved touches:

| | accepted |
|---|---|
| right finger, first touch | 23 of 36 |
| wrong finger | 0 of 180 (best score 0.59) |

A wrong finger gets in about 1 time in 500: an estimate, not a measurement. Use it for a lock screen, **not for sudo**. Status: not yet confirmed on a real installed system.

## Use it

NixOS: import `nixosModules.default`, and set `security.pam.services.<name>.fprintAuth` yourself. NixOS turns it on everywhere as soon as fprintd runs. Elsewhere: apply `elan-0903-own-matching.patch` to libfprint 1.94.9 and build it.

```bash
fprintd-enroll -f right-index-finger    # 20 touches; move the finger a little each time
fprintd-verify
```

`finger-scan` takes test scans (private: they stay on your computer). `replay/build` plays them through the real driver.

## Licence

LGPL 2.1 or later, like libfprint.
