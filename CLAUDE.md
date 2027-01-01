# Rules for this repo

This is one part of Enma, the desktop in the folder `My_os_rise` (in its code it is still called OS Rise). Enma takes its newest version from GitHub (branch `main`), tests it, and only then uses it.

- Work here, never in the copy inside Enma: the next update would overwrite it, and Enma's check refuses it.
- Push to `main` only what works. Bigger work: a branch, merged when it is done.
- These paths are copied into Enma, so keep their names: `elan-0903-own-matching.patch`, `module.nix`, `finger-scan`, `replay`, `tests/test_finger_scan.py`. If one must move, change `parts.json` in Enma too.
- Everything else here (guide, flake, stand-ins) stays here.
- Before a push: `python3 -m unittest discover -s tests` and `nix build`. A change of the matching also needs `replay/build` with real scans.
- Never commit private things: fingerprint scans, film or game pictures, names, mail addresses, keys.
- Never run a test on the owner's real desktop. Use the repo `headless-hyprland`.
