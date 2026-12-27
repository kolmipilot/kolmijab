# HEMTT Development Guidelines — Arma 3 Mod Development

## Purpose

This skill defines how to use HEMTT to check, build, troubleshoot and release the current Arma 3 mod.

It covers:
- Project validation with `hemtt check`
- Lints and warning suppression
- Project and addon configuration
- Development, test and release builds
- Hooks and scripts
- Common errors and their causes

**This skill complements `docs/skills/arma3/skill.md`, `docs/skills/ace/skill.md` and `docs/skills/cba/skill.md`.**

Do not duplicate SQF coding standards, macro rules or framework guidelines here. Follow those skills separately.

General HEMTT facts in this document were checked against the HEMTT Book, the HEMTT source and a trial run of HEMTT `1.25.0`. HEMTT changes often. If the installed version behaves differently, trust the installed version and the current documentation.

---

# 1. Official HEMTT References

Primary references:

- Documentation (The HEMTT Book): https://hemtt.dev/
- Documentation index for AI agents: https://hemtt.dev/llms.txt
- Commands: https://hemtt.dev/commands/
- Configuration: https://hemtt.dev/configuration/
- Lints: https://hemtt.dev/lints/
- Source repository: https://github.com/BrettMayson/HEMTT
- Releases: https://github.com/BrettMayson/HEMTT/releases

The installed version documents itself:

```powershell
hemtt --version
hemtt check --help
hemtt explain L-S14
```

Never invent commands, flags, configuration keys or lint names. Verify them with `--help`, `hemtt explain` or the HEMTT Book.

---

# 2. Project-Specific HEMTT Integration

## 2.1 Project Layout

| Path | Purpose |
|---|---|
| `.hemtt/project.toml` | HEMTT project configuration. Required by HEMTT and by the Python tools. |
| `.hemtt/scripts/` | Rhai scripts started with `hemtt script`. |
| `.hemtt/hooks/` | Rhai hooks that run during builds. |
| `addons/` | Each folder is built into one PBO. |
| `addons/main/script_version.hpp` | Project version. HEMTT reads this path by default. |
| `include/` | Vendored CBA and Arma 3 headers, used instead of a P Drive. |
| `tools/` | Python validators and the release script. |

HEMTT creates `.hemttout/` and `releases/`. Both are ignored by Git. Do not edit or commit their contents.

This document describes the `.hemtt/` files as of 2026-12-26. Read the current files before relying on it.

## 2.2 Project Identity

The configuration must agree with the macros in `addons/main/script_mod.hpp` and with every `$PBOPREFIX$` file:

```toml
name = "kolmipilot's Joint Assault Bridge"
prefix = "kolmijab"
mainprefix = "z"
```

```text
z\kolmijab\addons\main
```

`name` and `prefix` are required. `mainprefix` is required by `hemtt launch`.

HEMTT no longer supports `hemtt.toml` or `hemtt.json`. Do not create them, even if another document mentions them.

## 2.3 Version

HEMTT reads `MAJOR`, `MINOR`, `PATCH` and the optional `BUILD` from `addons/main/script_version.hpp`.

This project sets `git_hash = 0`, so the Git commit hash is not added to the version. Without that setting, HEMTT adds the first 8 characters of the hash and requires a Git repository with at least one commit.

Do not change the version by hand for a release. Use the release workflow in section 6.

---

# 3. Validation

## 3.1 Standard Check

Run this after every change to a config, script or stringtable:

```powershell
hemtt check
```

It runs the same checks as `hemtt dev` without building PBOs.

The command returns a non-zero exit code when it finds errors. **Warnings and help messages do not change the exit code**, so read the complete output instead of relying on the exit code alone.

## 3.2 Useful Options

| Option | Purpose |
|---|---|
| `-p`, `--pedantic` | Also runs lints that are disabled by default. |
| `-e`, `--error-on-all` | Treats warnings and help messages as errors. |
| `-L <lint>` | Enables one lint by code or name. Can be repeated. |
| `--format json` | Writes the report as JSON, with files, lines and suggestions. |
| `--format sarif` | Writes the report for tools such as GitHub code scanning. |
| `--baseline-write <file>` | Saves the current warnings and help messages. |
| `--baseline-file <file>` | Shows only messages that are not in the saved file. |

Use `hemtt check` for ordinary work. Use `--pedantic` for a wider review, and treat its results as suggestions to evaluate.

Do not add a baseline unless the user approves it.

## 3.3 Project Validators

HEMTT does not replace the Python tools. Run them when the related files change:

```powershell
python tools/config_style_checker.py
python tools/stringtable_validator.py
```

Both need `.hemtt/project.toml` to find the project name and prefix.

## 3.4 Formatting

`hemtt format` formats SQF and config files. It changes only white space.

```powershell
hemtt format --check
hemtt format addons/common/functions/fnc_getMinesInBox.sqf
```

- Use `--check` to list unformatted files without changing them.
- Pass specific paths to avoid unrelated changes.
- Do not format the whole project unless requested.

## 3.5 Limits of Validation

`hemtt check` is static analysis. It cannot confirm:
- In-game behaviour.
- Multiplayer synchronisation or locality in a real session.
- Model, animation or texture appearance.
- Performance.

Never describe a passing check as an in-game test.

---

# 4. Lints

## 4.1 Reading Lint Codes

| Code | Area |
|---|---|
| `L-C..` | Config |
| `L-S..` | SQF |
| `L-L..` | Stringtables |
| `PW..` | Preprocessor warnings |

To see what a lint means, with its options and examples:

```powershell
hemtt explain L-S14
hemtt explain unused
```

## 4.2 Fix the Cause First

When a lint is reported:

1. Read the complete message, including notes and help.
2. Run `hemtt explain` for unfamiliar codes.
3. Inspect the affected code and its macros.
4. Fix the underlying problem.
5. Run `hemtt check` again.

Do not disable a lint, reduce its severity or suppress a warning simply to get a clean result.

## 4.3 Approved Exceptions

If a report is a confirmed false positive, explain why and ask the user before suppressing it. Use the smallest possible scope:

```sqf
#pragma hemtt suppress sqf.if_not_else
if (!_ready) then { hint "wait" } else { hint "go" };
```

Without a scope, the suppression applies only to the next line of code. The other scopes are `file` and `config`.

## 4.4 Project Lint Settings

Project-wide lint settings are stored in `.hemtt/lints.toml`:

| Lint | Project setting |
|---|---|
| `sqf.banned_commands` | Bans `spawn`, `execVM` and `remoteExec`. Use unscheduled code, registered functions and CBA events instead. |
| `sqf.banned_macros` | Bans `DEBUG_MODE_FULL` and `DISABLE_COMPILE_CACHE` in release builds. |
| `sqf.undefined` | Enabled, including code that is not called from anywhere. |
| `sqf.not_private` | Enabled. Declare local variables with `private`. |
| `sqf.this_call` | Enabled. |
| `sqf.unused` | Enabled, but does not check `params`. |
| `sqf.shadowed` | Disabled. |
| `config.file_type` | Files without an extension are not allowed. |
| `stringtables.usage` | Unused stringtable keys are ignored. |

Changing them affects the whole project and requires user approval.

---

# 5. Configuration and Builds

## 5.1 Build Commands

| Command | Output | Use |
|---|---|---|
| `hemtt check` | None | Fast validation. |
| `hemtt dev` | `.hemttout/dev` | Development build with links to the source folders, for file patching. Does not binarize by default. |
| `hemtt launch` | `.hemttout/dev` | Runs the dev build, then starts Arma 3. |
| `hemtt build` | `.hemttout/build` | Binarized build for local testing before a release. |
| `hemtt release` | `.hemttout/release`, `releases/` | Signed release build. See section 6. |

`hemtt clean` removes `.hemttout` and temporary build files.

Full binarization requires Arma 3 Tools. Without them, HEMTT reports `BBW1` and continues. Treat such a build as incomplete once the mod contains models or other files that need binarization.

## 5.2 Launch Profiles

Launch profiles are stored in `.hemtt/launch.toml`:

| Command | Loads |
|---|---|
| `hemtt launch` | CBA_A3, ACE3 and several editing and development mods. |
| `hemtt launch rhs` | The default profile and the RHS mods. |
| `hemtt launch cup` | The default profile and the CUP mods. |
| `hemtt launch cfp` | The `cup` profile and CFP. |

HEMTT does not subscribe to Workshop items. Subscribe to them in Steam first.

The default profile loads ACE3, so a successful launch does not prove that the mod works without ACE3.

## 5.3 Files Outside Addons

HEMTT copies only these root files into the build by default, when they exist:

- `mod.cpp`
- `meta.cpp`
- `LICENSE`
- `logo_ca.paa`
- `logo_co.paa`

This project uses a different name for its licence, so it is listed under `[files] include` in `.hemtt/project.toml`, together with `README.md`.

The mod has no logo yet. When kolmipilot supplies `logo_kolmijab_ca.paa`, add it to the list and set the picture fields in `mod.cpp`.

The list also contains `meta.cpp`, which does not exist yet. Do not create it unless requested.

## 5.4 Addon Configuration

An addon can have an optional `addon.toml` in its own folder, for example to exclude files from its PBO or from binarization:

```toml
# addons/<addon>/addon.toml
[files]
exclude = ["data/*.psd"]

[binarize]
exclude = ["data/*.p3d"]
```

Do not disable `rapify` or `binarize` to hide an error.

## 5.5 Includes and P Drive

Use the `include/` folder for external headers. Its folders must match the full in-game path, for example `include/x/cba/addons/main/script_macros_common.hpp`.

HEMTT does not require a P Drive by default and does not use one unless the project configuration requests it. Do not add a P Drive requirement without a clear reason.

## 5.6 Textures

`hemtt build` and `hemtt release` convert PNG and TGA files to PAA by default. The `[hemtt.paa]` section controls this.

PAA textures in this project are prepared manually by the user. Do not add source images to addon folders or change `[hemtt.paa]` unless requested.

---

# 6. Releases

Only create or publish a release when the user explicitly requests it.

Do not run `hemtt release` directly for a normal release. Use:

```powershell
python tools/release.py
```

| Flag | Result |
|---|---|
| *(default)* | Bumps the minor version and resets patch. |
| `--major` | Bumps the major version and resets minor and patch. |
| `--patch` | Bumps only the patch version. |
| `--skip-bump` | Keeps the current version. |

The script performs these steps:

1. Bumps the version with `update_major.rhai`, `update_minor.rhai` or `update_patch.rhai` from `.hemtt/scripts/`.
2. Makes `[hemtt.release] folder` safe for Windows, if required.
3. Runs `tools/config_style_checker.py`.
4. Runs `hemtt release`.

**The version is bumped before validation.** If a later step fails, the new version remains in `script_version.hpp`. After fixing the problem, use `--skip-bump` to avoid a second bump.

The script does not run `stringtable_validator.py`. Run it separately before a release.

HEMTT creates the archives in `releases/`. A post-release hook then renames the versioned archive to `<folder>_v<version>.zip`. `<folder>` is the name of the project folder on disk, not the mod name.

## 6.1 Signing

HEMTT signs each release with a new private key and does not store it. This is the recommended setup and needs no configuration.

Do not:
- Create a reusable private key with `hemtt keys generate`.
- Disable signing for a public release.
- Commit private keys.

## 6.2 Publishing

`hemtt publish` builds a release and uploads it to the Steam Workshop. It affects a public page. Never run it unless the user explicitly requests it.

---

# 7. Hooks and Scripts

HEMTT uses the Rhai language for automation.

| Phase | When it runs |
|---|---|
| `pre_build` | Before preprocessing, binarization and packing. |
| `post_build` | After packing, before release tasks. |
| `pre_release` | Before release tasks. Release only. |
| `archive` | Before the release files are archived. |
| `post_release` | After the archives are created. Release only. |

- Hooks are stored in `.hemtt/hooks/<phase>/` and run in alphabetical order.
- `pre_build` and `post_build` use a virtual file system. The other phases and all scripts work on real files.
- Run a script with `hemtt script <name>`. HEMTT finds `.hemtt/scripts/<name>.rhai`.

The project defines these hooks:

| Hook | Purpose |
|---|---|
| `pre_build/01_set_version.rhai` | Replaces `TMP_VERSION` in the built copies of `mod.cpp` and `README.md`. |
| `pre_release/01_check_release_folder.rhai` | Stops the release if the prefix or release folder is not a valid Windows name. |
| `post_release/01_move_readme.rhai` | Overwrites the root `README.md` with `docs/README.md` and fills in the version. |
| `post_release/02_rename_zip.rhai` | Renames the versioned release archive. |

Edit `docs/README.md`, not the root `README.md`, because a release overwrites the root file. Keep the `TMP_VERSION` placeholders.

Read existing hooks before changing the version, `mod.cpp`, `README.md` or the release process. They modify some of these files automatically.

---

# 8. Troubleshooting

| Symptom | Likely cause | Action |
|---|---|---|
| `.hemtt/project.toml` not found | Wrong working directory, or a missing `.hemtt/` folder. | Run HEMTT from the project root. Restore the folder from the repository. |
| Failed to find a git repository with at least one commit | `git_hash = 0` is missing from `[version]`. | Restore the project setting. |
| Include not found | Wrong path, or a header missing from `include/`. | Compare the include with the full path under `include/` and with `$PBOPREFIX$`. |
| `L-S79` function is never used (`--pedantic`) | Nothing in the project calls the function. | Check whether it is an example, unfinished or public. |
| `BBW1` Arma 3 Tools not found | Arma 3 Tools are missing. | Install them before testing a full build. |
| Changes do not appear in game | An old build, or file patching is not active. | Rebuild, then check the launch parameters. |

For environment problems, run:

```powershell
hemtt doctor
```

It reports the HEMTT version, Arma 3, Arma 3 Tools, the P Drive and the project configuration.

The complete log is stored in `.hemttout/latest.log`. For more detail, add `-v` or `-vv`.

---

# 9. AI-Assisted HEMTT Workflow

## Before implementation

1. Confirm that HEMTT is installed with `hemtt --version`.
2. Inspect `.hemtt/project.toml`, lint settings, hooks and scripts.
3. Run `hemtt check` to record existing problems.

## During implementation

- Run `hemtt check` after each logical change.
- Fix new errors before continuing.
- Do not fix unrelated existing warnings without approval. Report them instead.

## Before finishing

Verify:

- `hemtt check` was run after the last change.
- No new errors or warnings were introduced.
- The relevant Python validators pass.
- No lint was disabled without approval.
- No files from `.hemttout/` or `releases/` were added to the repository.

Report the exact commands that were run and any remaining warnings.

If HEMTT is not available, state that the project was not validated.

Never claim successful validation without actually running it.

---

# 10. Priority Rules

When working with HEMTT, prioritize:

1. Explicit user instructions.
2. Existing `.hemtt/` configuration and project release scripts.
3. Output and built-in help of the installed HEMTT version.
4. Official HEMTT documentation.
5. Official HEMTT source code.
6. Configurations of other mods, as examples only.

**Core principle:**

Use HEMTT to find and fix real problems, not to produce a clean report.

Never hide an error by weakening validation, and never release or publish without the user's request.
