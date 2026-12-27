---
title: TODO
status: draft 1, awaiting review
updated: 2026-12-27
tags: [kolmijab, todo]
---

# TODO

Work follows [[SPECIFICATION]]. A task is ticked only after it has been checked, as `AGENTS.md` requires.

## 1. Template

- [x] Project structure and skills, taken from the ABV mod (2026-12-27).
- [x] Run `hemtt check` on the template. No errors or warnings (2026-12-27).
- [ ] Approve `SPECIFICATION.md` and answer its open questions (kolmipilot).
- [ ] Logo `logo_kolmijab_ca.paa` (kolmipilot), then add it to `mod.cpp` and `.hemtt/project.toml`.
- [ ] Create the private GitHub repository (kolmipilot, at the end). The links in the project already point to `kolmipilot/kolmijab`, which does not exist yet.
- [x] Generate the Graphify graph with `graphify update .` and `graphify export obsidian`. Both are run by hand; no watcher was found running (2026-12-27).

## 2. Model

- [x] Supply pictures of the JAB (kolmipilot, 2026-12-27). They are in `models/`, which Git ignores.
- [ ] Settle the dimensions of the vehicle and the bridge.
- [ ] Find out whether rran81's permission covers this mod.
- [ ] Choose the parts to take from the ABV: hull, running gear, tracks, driver's place.
  - Start from `addons/vehicle/data/kolmiabv_abv.p3d` in the ABV repository, commit `8652ea3` on `main`.
  - The scripts that build it (`build_p3d.py`, `interior.py`, `m2.py`, `pose.py`) are in the project files under `stage4/r4/`. Do not start from `r23f.p3d` there: its `damper_*` selections are faulty.
- [ ] Model the scissor bridge and the launcher from scratch.
- [ ] Detail levels, collision, driving and hit geometry, named points and animations.

## 3. Vehicle

- [ ] Config with a driver and a commander, drivable in game.
- [ ] Eden and Zeus entry with a preview picture.

## 4. Bridge

- [ ] Verify the points in section 5 of the specification with a simple test bridge.
- [ ] Lay the bridge from the vehicle, with animation.
- [ ] Drive over the laid bridge with a tank, a wheeled vehicle, on foot and with AI.
- [ ] Pick the bridge up from either end.
- [ ] Damage to the bridge and the launcher.
- [ ] Test on a dedicated server, with a change of driver and a late joiner.

## 5. Release

- [ ] English and Polish texts.
- [ ] Release with `python tools/release.py`, then replace the Workshop ID placeholder in `docs/README.md`.
