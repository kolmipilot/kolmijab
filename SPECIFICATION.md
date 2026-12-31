---
title: Specification
status: draft 1, awaiting review
updated: 2026-12-27
tags: [kolmijab, specification]
---

# kolmipilot's Joint Assault Bridge: Specification

This draft becomes the project's source of truth once kolmipilot approves it. Tasks are in [[TODO]].

| Mark | Meaning |
|---|---|
| **[Fact]** | Checked against a source in section 7, or against files on disk. |
| **[Decided]** | Chosen by kolmipilot, with the date. |
| **[Proposed]** | A recommendation, not decided until kolmipilot agrees. |

## 1. Goal

**[Decided] 2026-12-27.** Add the US Joint Assault Bridge (JAB) to Arma 3. The folding bridge must be fully functional.

**[Proposed]** Fully functional means: the crew unfolds the bridge from the vehicle over a gap, tanks and other vehicles drive across it, and the crew folds it back onto the vehicle from either end.

## 2. The real vehicle

**Designation: M1110.** The US government's arms sales notice for Poland calls the vehicle "M1110 Joint Assault Bridge" [Fact] S1. Wikipedia and some press call it M1074 [Fact] S2, S3. M1074 is also the number of a Palletized Load System truck [Fact] S4. No US Army document that explains the two numbers was found. The mod uses M1110. [Proposed]

| Item | Value | Mark |
|---|---|---|
| Hull | M1A1 Abrams with the heavier M1A2 suspension | [Fact] S1 |
| Launcher | Hydraulic, lays and retrieves the bridge | [Fact] S1 |
| Bridge | Heavy Assault Scissor Bridge, MLC 115 normal, MLC 124 caution | [Fact] S1 |
| Crew | 2 | [Fact] S2 |
| Armament | None | [Fact] S2 |
| Weight | 68.7 short tons | [Fact] S2 |
| Size with bridge | 9.83 m long, 3.66 m wide, 3.08 m high | [Fact] S2, S3 |
| Folded bridge | 11.7 m long, 14 or 15 tons depending on the source | [Fact] S2, S3 |
| Largest gap | 18.3 m | [Fact] S3 |
| Laying time | 3 to 5 minutes | [Fact] S3 |

The length of 9.83 m with the bridge is shorter than the folded bridge itself, so one of the two figures is wrong or measured differently. Settle the dimensions before modelling.

## 3. Model

- **[Decided] 2026-12-27.** Part of the model comes from the ABV mod. The bridge is modelled from scratch.
- **[Decided] 2026-12-27.** Modelling starts only after kolmipilot has supplied screenshots of the JAB.
- **Licence.** The ABV hull is derived from rran81's model, used with the author's permission as reported by kolmipilot, who confirmed on 2026-12-28 that it covers this mod too. The credit is in `THIRD-PARTY-NOTICES.md`.

## 4. Architecture

Prefix `z\kolmijab`, HEMTT and CBA, laid out like the ABV mod.

| Addon | Responsibility |
|---|---|
| `main` | Macros, versions, dependency checks. |
| `common` | Helpers shared by the systems. |
| `bridge` | Bridge state, laying, retrieving, the laid bridge as an object. |
| `vehicle` | Vehicle config, model, textures, crew. |

`vehicle` depends on `bridge`, and `bridge` on `common`. How the finished bridge behaves is described in the [guide](docs/GUIDE.md).

Rules taken over from the ABV mod [Proposed]: the server decides and checks requests, players who join late see the right state, no loops while nothing happens, tunable values are CBA settings, and all player-facing text is in `stringtable.xml` in English and Polish.

**Tracks.** (Asked for by kolmipilot, 2026-12-31.) The track is made of links, as on the ABV. A destroyed track comes off the wheels, left and right separately, and is back after any repair.

**Protection.** (Decided by kolmipilot, 2026-12-30.) The mod works out the hits of its own vehicle, the same with ACE vehicle damage, without it and without ACE. The depth that a round goes through, taken from its config, is compared with the thickness of the plate that was hit. What is left over is the damage, so weapons of other mods work too. A hit in front takes the hull. A hit in the side takes the hull and the track there, in the rear third also the engine. The rear plate takes the engine first. The launcher and the folded bridge take hits of their own. Besides the parts, every hit adds to one sum for the whole vehicle, which is destroyed when it is full. Repairing the parts takes the sum down. The first anti-tank mine breaks the track on its side and costs the hull 20 to 30 %; crew and engine are unhurt, and the fourth destroys the vehicle. .50 cal fire and 30 mm high explosive do nothing. Bombs, artillery, satchels, fire and falls stay with the game. Each hit is counted once, where the vehicle is local.

Measured by `damage_test`, after that many hits in one place:

| Weapon | Part broken after | Vehicle destroyed after |
|---|---|---|
| RPG-7 | 3 hits | 5 to 7 |
| RPG-32 | 1 to 2 | 1 to 3 |
| NLAW | 2 | 2 to 3 |
| Titan AT | 1 to 2 | 1 to 2 |

ACE vehicle damage does not see this vehicle. What gets lost with it: chance fires, ammunition that cooks off after a single hit, and a gun that jams. The crew can still be wounded by a hit that goes through.

## 5. To verify before coding

- How vehicles, players and AI drive over a bridge object that was placed during the mission, also on a dedicated server.
- Whether the surface can be driven on while it is animated, or whether the unfolded bridge has to be a separate object that replaces the animated one.
- Which geometry the bridge needs to carry a tank, and how it behaves on uneven banks.
- Whether AI drivers can be made to use it.

## 6. Open questions

| # | Question | Draft assumes |
|---|---|---|
| Q1 | M1110 or M1074 in the vehicle's name? | M1110 |
| Q2 | Is ACE3 required? It is also undecided in the ABV mod. | **Decided 2026-12-30:** optional, as for the ABV |
| Q3 | Real laying time of 3 to 5 minutes, or shorter? | Shorter by default, as a setting |
| Q4 | Can the bridge be destroyed? | Yes |
| Q5 | Does rran81's permission cover this mod? | **Decided 2026-12-28:** yes, confirmed by kolmipilot |

## 7. Sources

Read on 2026-12-27.

- S1: [Federal Register 2023-21073, Arms Sales Notification](https://www.federalregister.gov/documents/2023/09/27/2023-21073/arms-sales-notification)
- S2: [Wikipedia, M1074 Joint Assault Bridge System](https://en.wikipedia.org/wiki/M1074_Joint_Assault_Bridge_System)
- S3: [MILMAG, Second batch of M1110 JAB assault bridges arrives in Poland](https://milmag.pl/en/second-batch-of-m1110-jab-assault-bridges-arrives-in-poland/)
- S4: [Wikipedia, Palletized Load System](https://en.wikipedia.org/wiki/Palletized_Load_System)
