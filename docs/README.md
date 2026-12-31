<!-- markdownlint-disable MD033 -->

<p align="center">
    <img src="./logo_kolmijab_ca.png" width="320" alt="Logo">
</p>

<h1 align="center">kolmipilot's Joint Assault Bridge</h1>
<p align="center">
    <a href="https://github.com/kolmipilot/kolmijab/releases/latest">
        <img src="https://img.shields.io/badge/Version-TMP_VERSION-blue?style=flat-square" alt="kolmipilot's Joint Assault Bridge Version">
    </a>
    <a href="https://github.com/kolmipilot/kolmijab/issues">
        <img src="https://img.shields.io/github/issues-raw/kolmipilot/kolmijab.svg?style=flat-square&label=Issues" alt="kolmipilot's Joint Assault Bridge Issues">
    </a>
    <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3865308529">
        <img src="https://img.shields.io/steam/downloads/3865308529.svg?style=flat-square&label=Downloads" alt="kolmipilot's Joint Assault Bridge Downloads">
    </a>
    <a href="https://github.com/kolmipilot/kolmijab/blob/main/LICENSE.md">
        <img src="https://files.bistudio.com/public/05cc43a8-c3a7-4355-b138-1a6b5a557da8-1" alt="kolmipilot's Joint Assault Bridge License">
    </a>
    <br>
    <img src="https://img.shields.io/github/actions/workflow/status/kolmipilot/kolmijab/hemtt.yml?style=flat-square&label=HEMTT" alt="HEMTT check">
    <img src="https://img.shields.io/github/actions/workflow/status/kolmipilot/kolmijab/style-check.yml?style=flat-square&label=Validate" alt="Validate tools">
</p>

<p align="center">
    <b>Requires <a href="https://github.com/CBATeam/CBA_A3/releases/latest">CBA A3</a></b>. Works with and without <a href="https://github.com/acemod/ACE3/releases/latest">ACE3</a>
</p>

**kolmipilot's Joint Assault Bridge** adds the M1110 Joint Assault Bridge to Arma 3, an armoured bridge layer on an Abrams chassis. Its scissor bridge is fully working: the crew lays it, tanks drive across, and the crew picks it up again from either end.

The vehicle is also part of [kolmipilot's Combat Engineering Vehicles](https://steamcommunity.com/sharedfiles/filedetails/?id=3865304707), a pack of three vehicles. You need either the pack or this mod, not both.

## Features

* **Scissor bridge:** 20.7 m long. It unfolds from the vehicle, adapts to slopes of up to 12 degrees and carries tanks.
* **Picked up from both ends:** Drive across and take the bridge along. Paint and damage are kept.
* **Checks the ground:** The launcher refuses with a clear message if the ground, deep water or people are in the way.
* **Two crew members:** Driver and commander, both with modelled places and live screens. Either of them can work the bridge.
* **Damage by place:** A broken launcher does not start until it is repaired.
* **Paint:** Woodland and sand.

The vehicle has no weapons, like the real one.

## Quick start

1. Place **M1110 JAB** in Eden or Zeus under BLUFOR, NATO, Tanks.
2. Stop at the edge of the gap, facing it. The engine may be off.
3. Open the ACE self interaction, or the action menu (mouse wheel) if you play without ACE, and choose **Lay bridge**. It takes 60 seconds by default. Do not move the vehicle.
4. Back off once the bridge is down, then drive across.

The [guide](./docs/GUIDE.md) explains picking the bridge up and every message.

## Known limits

* The bridge has been tested on a dedicated server with AI crews and with one player who joined a running mission, but not yet with several players at once.
* AI drives around the bridge and not over it, unless a script gives it a path.
* If the vehicle drives forward in the first seconds after laying, its blade passes through the bridge.

## Building

Install [HEMTT](https://hemtt.dev/installation/index.html) and Arma 3 Tools, then run these commands in the project folder:

```powershell
hemtt check
hemtt build
```

`hemtt check` validates the project. `hemtt build` creates a local test build in `.hemttout/build`.

The models of the vehicle and of the bridge are not in this repository because of their size. They are only in the release packages on GitHub and Steam.

## Requirements

* **Arma 3:** 2.20 or later, or newer if you use an ACE3 version that asks for it
* **CBA A3:** 3.19.0 or later
* **ACE3:** optional. With it, the functions are in its interaction menu, and its repair and cargo systems work with the vehicle

Everyone on a server needs the mod, and so does the server. The release contains the server key in `keys`.

## Documentation

* [Guide](./docs/GUIDE.md) - How to use the vehicle, settings, and notes for mission makers
* [Changelog](./CHANGELOG.md)
* [Specification](./SPECIFICATION.md) and [open work](./TODO.md)
* For developers: [HEMTT](./docs/skills/hemtt/skill.md), [Arma 3](./docs/skills/arma3/skill.md), [CBA](./docs/skills/cba/skill.md), [ACE3](./docs/skills/ace/skill.md), [template and tools](./docs/TEMPLATE-GUIDE.md)

## Contributing

See the [Contributing Setup & Guidelines](./.github/CONTRIBUTING.md).

## Credits

The hull is derived from ["M1150 ABV Breacher – US Army (WARNO mod)"](https://sketchfab.com/3d-models/m1150-abv-breacher-us-army-warno-mod-5e24a82f057c428882719ef7379de3e8) by [rran81](https://sketchfab.com/rran81). The bridge, launcher, wheels, tracks and interior are kolmipilot's own work.

Based on A3_Mod_Template by WOJTEK885. Includes header files from [CBA_A3](https://github.com/CBATeam/CBA_A3) and development tools derived from [ACE3](https://github.com/acemod/ACE3).

## License

kolmipilot's Joint Assault Bridge is licensed under [APL-ND](./LICENSE.md). The hull by rran81 is not covered by this license. Some files come from other projects and keep their own licenses, see [Third-party notices](./THIRD-PARTY-NOTICES.md).
