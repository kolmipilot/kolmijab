# Changelog

Versions follow `major.minor.patch`.

## 1.2.0 - 2026-12-31

New

- ACE3 is optional, only CBA is required. Without ACE the bridge is worked from the action menu
- The commander can lay and pick up the bridge alone, also with the engine off
- New textures: sharp 4096 px sets for the hull, the launcher and the bridge
- Tracks made of links. A destroyed track comes off, left and right separately, until it is repaired
- Working tail lights
- New preview pictures in Eden and in the garage

Changed

- The bridge is 20.7 m long, 1.5 m more than before
- New damage model, the same with and without ACE. The part that is hit takes the damage, by the penetration of the weapon and the plate at that place
- The first anti-tank mine breaks the track and damages the hull, but does not hurt the crew
- Rebuilt hull with new skirts, rear and wheels

Fixed

- The side skirts no longer flicker or change shape with the distance
- Rockets no longer pass through the gap below the folded bridge
- The turned-out driver no longer sees the ground through the front of the hull

Notes

- Custom retextures have to be redone, because the texture selections (`hiddenSelections`) have changed. Missions that store texture paths may look wrong. The built-in paints are fine
- ACE vehicle damage no longer handles this vehicle. The mod works out the damage itself, so there are no chance fires, no ammunition that cooks off after one hit and no jammed gun
- The models are no longer in the GitHub repository because of their size. They are only in the release packages on GitHub and Steam

## 1.1.1 - 2026-12-28

- New icon

## 1.1.0 - 2026-12-28

- Cabin panels are now 3D: switches, knobs, gauges, lamps, radios, keyboards and screen frames
- The notices record that the hull author's permission covers this mod

## 1.0.0 - 2026-12-28

First release.

- M1110 JAB in woodland and sand, with modelled places for driver and commander
- Working 19.2 m scissor bridge that carries tanks
- The bridge can be picked up from either end
- Clear messages when the ground does not allow the bridge
- Laying time from 10 to 300 seconds
- CBA settings, one key for the bridge, and English and Polish texts
