<!-- markdownlint-disable MD033 -->

<h1 align="center">kolmipilot's Joint Assault Bridge</h1>
<p align="center">
    <a href="https://github.com/kolmipilot/kolmijab/releases/latest">
        <img src="https://img.shields.io/badge/Version-TMP_VERSION-blue?style=flat-square" alt="kolmipilot's Joint Assault Bridge Version">
    </a>
    <a href="https://github.com/kolmipilot/kolmijab/issues">
        <img src="https://img.shields.io/github/issues-raw/kolmipilot/kolmijab.svg?style=flat-square&label=Issues" alt="kolmipilot's Joint Assault Bridge Issues">
    </a>
    <!-- Enable after the first Steam Workshop upload and replace TMP_MOD_ID:
    <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=TMP_MOD_ID">
        <img src="https://img.shields.io/steam/downloads/TMP_MOD_ID.svg?style=flat-square&label=Downloads" alt="kolmipilot's Joint Assault Bridge Downloads">
    </a>
    -->
    <a href="https://github.com/kolmipilot/kolmijab/blob/master/LICENSE.md">
        <img src="https://files.bistudio.com/public/05cc43a8-c3a7-4355-b138-1a6b5a557da8-1" alt="kolmipilot's Joint Assault Bridge License">
    </a>
    <br>
    <img src="https://img.shields.io/github/actions/workflow/status/kolmipilot/kolmijab/hemtt.yml?style=flat-square&label=HEMTT" alt="HEMTT check">
    <img src="https://img.shields.io/github/actions/workflow/status/kolmipilot/kolmijab/style-check.yml?style=flat-square&label=Validate" alt="Validate tools">
</p>

<p align="center">
    <b>Requires the latest version of <a href="https://github.com/CBATeam/CBA_A3/releases/latest">CBA A3</a></b>
</p>

**kolmipilot's Joint Assault Bridge** (KOLMIJAB) is an Arma 3 mod in early development. Its goal is to add the M1110 Joint Assault Bridge, an armoured bridge layer on an Abrams chassis with a bridge that other vehicles can really cross.

> [!IMPORTANT]
> The mod is only a project template so far. It adds nothing to the game yet.

## Current State

* **Framework:** Main and common addons, and empty vehicle and bridge addons, with CBA versioning and function registration.
* **Vehicle and bridge:** Not started.
* **Public release:** None.

## Planned Features

* **Bridge layer:** A drivable tracked vehicle with a crew of two.
* **Scissor bridge:** The crew lays the bridge over a gap, vehicles drive across, and the crew picks it up again from either end.

## Requirements

* **Arma 3:** 2.20 or later
* **CBA A3:** 3.19.0 or later

## Documentation

* [HEMTT Guidelines](./docs/skills/hemtt/skill.md) - Checking, building and releasing the mod
* [Arma 3 Guidelines](./docs/skills/arma3/skill.md) - SQF, configuration and engine integration
* [CBA Guidelines](./docs/skills/cba/skill.md) - Events, settings and keybindings
* [ACE3 Guidelines](./docs/skills/ace/skill.md) - Coding standards and ACE3 integration
* [Template Guide](./docs/TEMPLATE-GUIDE.md) - Project template, tools and versioning

## Building

Install [HEMTT](https://hemtt.dev/installation/index.html), then run these commands in the project folder:

```powershell
hemtt check
hemtt build
```

`hemtt check` validates the project. `hemtt build` creates a local test build in `.hemttout/build`.

## Contributing

For new contributors, see the [Contributing Setup & Guidelines](./.github/CONTRIBUTING.md).

## Credits

Based on A3_Mod_Template by WOJTEK885. Includes header files from [CBA_A3](https://github.com/CBATeam/CBA_A3) and development tools derived from [ACE3](https://github.com/acemod/ACE3).

## License

kolmipilot's Joint Assault Bridge is licensed under [APL-ND](./LICENSE.md). Some files come from other projects and keep their own licenses, see [Third-party notices](./THIRD-PARTY-NOTICES.md).
