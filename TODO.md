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
- [x] Logo `logo_kolmijab_ca.paa` in `mod.cpp` and `.hemtt/project.toml`, made from the mod's own model (2026-12-28).
- [x] Create the private GitHub repository `kolmipilot/kolmijab` (kolmipilot, 2026-12-27).
- [x] Generate the Graphify graph with `graphify update .` and `graphify export obsidian`. Both are run by hand; no watcher was found running (2026-12-27).

## 2. Model

- [x] Supply pictures of the JAB (kolmipilot, 2026-12-27). They are in `models/`, which Git ignores.
- [x] Dimensions of the vehicle and the bridge. The laid bridge is 20.7 m long, 1.5 m more since 2026-12-31.
- [x] Find out whether rran81's permission covers this mod. It does, confirmed by kolmipilot (2026-12-28).
- [x] Take hull, running gear, tracks and driver's place from the ABV.
- [x] Track made of links, a destroyed track comes off, left and right separately (2026-12-31).
- [x] Model the scissor bridge and the launcher from scratch, with woodland and sand paint.
- [x] Detail levels, collision, driving and hit geometry, named points and animations.
- [x] Commander's place in the hull under the cupola, with windows, consoles, camera picture and a live bridge screen. Seen in the game by kolmipilot.
- [x] Switches, knobs, gauges, lamps, radios, keyboards and screen frames on the driver's and commander's panels are real 3D parts instead of flat pictures; the layout and the screens are unchanged. Seen from every seat in the game (2026-12-28).
- [x] Hatch that opens over the commander. He can turn out under the folded bridge too. The lid swings to the back, under the bridge.
- [x] Stripes in the shadow from the hatch: the shadow mesh of its ring is one closed solid now.
- [x] Look at the shadow around the hatch in the game. Seen by kolmipilot.
- [x] The driver no longer sees the ground through the front of the hull when turned out. The wall of the hatch well and the raised ring were missing, all detail levels and both paints (2026-12-31).
- [x] Collision with buildings: the folded launcher stops the vehicle, the bridge only while it is on the vehicle.
- [x] Frame in Eden fits the vehicle.
- [x] 3.5 s freeze when the vehicle is first placed after `hemtt launch`: file patching loads the raw model. Off in `.hemtt/launch.toml`.
- [ ] In the last second or two of laying, the far half of the bridge is not drawn while the vehicle itself is out of view.
- [x] Turns about 20 % faster on the spot. With still more force the AI strays from the middle of the bridge.
- [ ] Look at the turned out commander in the game: hands, height, lid.
- [x] Remove the muzzle flash of the ABV's machine gun that hung over the cylinders.
- [ ] Look at the model in the game: textures, distant detail levels, shadows, interior, and the blade and the bridge while they move (kolmipilot). Only renders and a server without a picture have been used so far.
- [x] New UV layout and new textures: one 4096 px set for the hull, one for the superstructure with the launcher and the skirts, one for the bridge. Selections `camo_hull`, `camo_launcher`, `camo_bridge` and `camo_gear`. Beams of the launcher and plates of the bridge that were inside out, and showed as dark patches, are turned round (2026-12-31).
- [x] Hull rebuilt: skirts, rear with louvres, tail light clusters whose red lenses light up, front lower plate, wheels, closed track links, and wheel stubs on the axles. Paint runs on across the plates. Looked at in game in both paints, from all sides, with whole and torn tracks (2026-12-31).

## 3. Vehicle

- [x] Config with a driver and a commander. An AI drives it on a road and over the bridge on a local server (2026-12-27).
- [x] Eden and Zeus entry with a preview picture.
- [x] Damage by place and by the penetration of the weapon, the same with and without ACE. `hemtt launch damage_test` and `damage_test_no_ace` before every release, all 24 cases have to pass (2026-12-31).
- [ ] The paint does not change when the vehicle is damaged or destroyed.
- [ ] Drive it as a player: both seats, commander's place, camera and screens, driver's screen, getting in and out, sounds.

## 4. Bridge

Checked on local dedicated servers without players (2026-12-27).

- [x] Lay the bridge on flat ground and on slopes up to 12 degrees. The default pace takes 60 seconds.
- [x] The engine may be off, and the commander can lay the bridge without a driver (2026-12-31).
- [x] Refuse with people in the way, on ground that is too uneven, and over deep water.
- [x] Drive over the laid bridge with a tank, an MRAP, a truck and the JAB, driven by AI on a scripted path. A soldier and a tank stand on it, the tank also with nothing underneath.
- [x] Pick the bridge up from the other end. Paint and damage are kept.
- [x] Fold the empty launcher in 12 seconds and let the vehicle drive off meanwhile, backwards or forwards over the bridge.
- [ ] The blade passes through the bridge if the vehicle drives forward in the first seconds of folding.
- [x] Stop halfway, by request and because the vehicle moved.
- [ ] Find out why one of about 35 test runs on slopes put no bridge down. It did not happen again in 29 runs that logged the reason.
- [ ] AI drives around the bridge instead of over it unless a script gives it a path.
- [x] A broken launcher does not start until it is repaired. One that breaks while it moves still finishes.
- [x] ACE3 is no longer required. Without it the bridge is worked from the action menu, with it from the ACE self interaction as before (2026-12-30).
- [x] Menu test for every release: `hemtt launch menu_test` and `hemtt launch menu_test_no_ace`. A player uses the entries and the key from both seats. All 16 cases have to pass (2026-12-31).
- [x] Late joiner on a local server: laid bridge, menu and key, with and without ACE (2026-12-30).
- [ ] Test with several players and a change of driver.

## 5. Release

- [x] English and Polish texts.
- [x] README, guide, changelog and Workshop description in `docs/` (2026-12-28).
- [x] Version 1.1.1 and its signed release zip, built locally (2026-12-28). Not published.
- [x] Upload to the Steam Workshop (kolmipilot), item 3865308529, with the link and badge in the README (2026-12-28).
- [ ] Publish the GitHub repository and its release.
- [ ] Keep a copy of rran81's written permission (kolmipilot).
