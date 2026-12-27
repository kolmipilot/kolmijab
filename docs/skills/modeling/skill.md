# 3D Modeling: Arma 3 Models with the Modeling Pipeline

## Purpose

This skill defines how to create and edit 3D models for this mod with the external modeling pipeline.

**The pipeline was not made for Arma 3.** It targets glTF and the Godot engine. It is good at building, measuring and rendering geometry, but it cannot read or write P3D and knows nothing about Arma detail levels, selections or materials. Use it as a workshop for geometry. This skill, not the pipeline's own documentation, decides what counts as a finished model.

Read `docs/skills/arma3/skill.md` as well. For building the mod, read `docs/skills/hemtt/skill.md`.

---

## 1. Where the pipeline is

`%USERPROFILE%\Desktop\paaa\modeling_pipeline\modeling_pipeline` on kolmipilot's computer. If it is not there, ask for its location.

Before the first use in a session, read its `AGENTS.md`, then only the sections of `RAPORT.md` that the task needs (both are in Polish). Do not read or index `runtime/`, `out/` or the ZIP.

Rules:

- **Do not change the pipeline.** Its files are checked against `sha256.json`. Put Arma-specific scripts and job files outside it.
- **Do not copy it into this repository.** Only finished game files belong in `addons/`.
- **Set `PIPE_OUT` to a job folder of your own**, outside `addons/`. Otherwise results land in the pipeline's `out/` and overwrite earlier ones.

```powershell
$pipe = "$env:USERPROFILE\Desktop\paaa\modeling_pipeline\modeling_pipeline"
$env:PIPE_OUT = "<job folder>\out"
& "$pipe\run.cmd" doctor
```

Require exit code 0 and a final `PASS`. Run `verify` and `test` once on a new copy of the pipeline, not for every job.

---

## 2. Decide whether to use it

| Task | Approach |
|---|---|
| New simple prop | `.pipe` recipe and `sculta`, then `convert` to BLEND |
| New precise part, such as a launcher or marker dispenser | Own `bpy` script using `tools/kit` (`geom.py`, `hard.py`), run in the pipeline's Blender |
| Supplied GLB or FBX model | Clean up in Blender. Check size and triangles with `glb` after exporting to GLB |
| Replacing or adding a part of an existing P3D | Build only that part with the pipeline, then merge it into the P3D (section 5) |
| Moving points, or changing selections, mass, proxies or memory points in a P3D | **Not the pipeline.** Edit the P3D directly |
| Animation, hidden selection or material change | Usually `model.cfg`, config or RVMAT only. Check this first |

---

## 3. What to use, adapt and ignore

| Pipeline feature | In this project |
|---|---|
| `sculta`, `convert`, `bake`, `tools/kit` | Use for geometry, UVs and source maps |
| `studio` (final, clay and wire renders) | Use to judge shape before texturing. It does not show how Arma will look |
| `glb --expect-dims --max-tris --allow-degenerate-ratio 0` | Use as a check before conversion. Dimensions are width, height, depth in metres |
| `demo`, `block`, `parts.json` | Drink can example. Do not use as a template for vehicles |
| LOD0 and LOD1 as separate files | Replace with Arma LODs inside one P3D (section 4) |
| Materials and `*_arm.png` | Do not carry over. Arma uses RVMAT files and `_co`, `_nohq`, `_smdi` and `_as` textures |
| `engine` and Godot import | Skip. A pass says nothing about Arma |
| Pipeline `PASS` | Means the GLB is sound, not that the model works in the game |
| `geom.py` coordinates | Written for Godot, where forward is -Z. Do not assume they match Arma |

---

## 4. Arma requirements

Settle these before modelling. This mod has no models yet. Use the ones in kolmipilot's ABV mod as the reference, in `C:\Users\matik\Desktop\merlbtest\kolmi-abv\kolmiabv` (called the ABV mod below): `addons/vehicle/data/kolmiabv_abv.p3d`, `addons/line_charge/data/charge_segment.p3d` and `addons/vehicle/data/model.cfg`. Read them only; copy a file before working on it.

### Axes and scale

- Units are metres. In P3D, X is right, Y is up and Z is forward. In `kolmiabv_abv.p3d` the plow points to +Z and the ground is at Y = 0.
- The A3OB exporter (section 6) writes Blender (X, Y, Z) as P3D (X, Z, Y). **In Blender the front must point to +Y**, right to +X and up to +Z.
- The pipeline's example faces -Y in Blender, and Godot's forward is -Z. Turn such a model 180 degrees around Z before export. Never mirror it. Confirm with something asymmetric, such as text or a part on one side only.

### Detail levels

Detail levels (LODs) in the ABV, as of 2026-12-26:

| LOD | Resolution value | Notes |
|---|---|---|
| Visual | 1, 3, 10, 20 | About 45,800, 26,400, 10,400 and 6,600 triangles |
| View Gunner, View Pilot | 1000, 1100 | Commander's and driver's interiors |
| Shadow | 10000 | Closed, triangulated, sharp edges, no texture, not larger than the visual model |
| Geometry | 1e13 | Closed convex parts named `ComponentXX`, mass, named properties |
| PhysX geometry | 4e13 | Simple convex parts |
| Memory | 1e15 | Points and axes only |
| Land Contact | 2e15 | Points only |
| Hit Points | 5e15 | `hit_*` points that match the config |
| View Geometry, Fire Geometry | 6e15, 7e15 | Convex parts; Fire Geometry needs a penetration RVMAT |

A small prop needs fewer: `charge_segment.p3d` has visual LODs 1, 3 and 8 and a Geometry LOD. Do not export the visual mesh as collision geometry, and do not use `decimate` on Geometry, Shadow or Memory LODs.

### Names and links

- Selections, bones, axes and memory points must match `model.cfg`, the vehicle config and the scripts. Search the repository before renaming or removing one.
- An animated part needs its selection in every visual LOD where it appears, and in the geometry LODs where it moves.
- Moving parts must be separate meshes with a clean pivot, not one joined hull.
- Texture and RVMAT paths use the form `z\kolmijab\addons\<addon>\data\...`. No absolute paths or paths into the pipeline.
- A model with a `model.cfg` class needs the class name to match the P3D file name.

### Textures

- PAA files are prepared by kolmipilot, as `AGENTS.md` requires. Deliver PNG or TGA source maps and say what each is for. Create PAA files only when asked.
- The pipeline's normal maps are OpenGL (+Y). Which green channel direction `_nohq` needs is **not confirmed** here: compare with an existing texture in the game before delivering a set.
- ARM stores occlusion, roughness and metalness. `_smdi` stores specular and gloss, so channels cannot just be renamed. Check the packing against the Bohemia wiki and the `abv_*_smdi.paa` files in the ABV mod.

### Sources to check

- [LOD](https://community.bistudio.com/wiki/LOD), [Creating Shadow LODs](https://community.bistudio.com/wiki/Creating_Shadow_LODs), [Named Properties](https://community.bistudio.com/wiki/Arma_3_Named_Properties)
- [Texture Naming Rules](https://community.bistudio.com/wiki/Arma:_Texture_Naming_Rules), [Tanks Config Guidelines](https://community.bistudio.com/wiki/Arma_3_Tanks_Config_Guidelines)

---

## 5. Editing an existing P3D

**Never send a whole P3D through GLB or FBX and back.** That drops LODs, selections, proxies, mass, named properties and memory points. Import and export it with A3OB instead (section 6).

1. Check `git status`. Work on a copy outside `addons/` and keep the original until the new file has been tested.
2. Record what the file contains: LODs, triangles, selections, proxies, named properties, mass and material paths.
3. Change only the LODs and parts the task needs. When a visible shape changes, check whether the Shadow, Geometry, View Geometry and Fire Geometry LODs must follow.
4. Compare the new file with the record. Explain every difference; an unexpected one is a fault.

The ABV mod's P3D files are editable (MLOD). Files taken from built PBOs are usually binarized (ODOL) and are not a source for editing. Do not convert other authors' models.

---

## 6. Exporting to P3D in background Blender

Use the **[Arma 3 Object Builder](https://extensions.blender.org/add-ons/arma3objectbuilder)** (A3OB) add-on, driven by Python scripts in Blender without a window. Do not depend on the Blender MCP server or on a Blender window that kolmipilot has open.

### Setup on kolmipilot's computer (checked 2026-12-26)

| Tool | Location |
|---|---|
| Blender for scripts | `runtime\blender\blender.exe` in the pipeline, version 5.2.2 |
| A3OB 2.5.1 | `%LOCALAPPDATA%\Packages\BlenderFoundation.Blender_ppwjx1n5r4v9t\LocalCache\Roaming\Blender Foundation\Blender\5.3\extensions\user_default\Arma3ObjectBuilder` |
| Arma 3 Tools | `D:\SteamLibrary\steamapps\common\Arma 3 Tools`, with `ObjectBuilder`, `ImageToPAA` and `Binarize` |

kolmipilot's own Blender 5.3 comes from the Microsoft Store. Its `blender.exe` refuses to start from a script ("access denied"), so use the pipeline's Blender with a copy of the add-on:

```powershell
$job = "<job folder>"
$a3ob = "$env:LOCALAPPDATA\Packages\BlenderFoundation.Blender_ppwjx1n5r4v9t\LocalCache\Roaming\Blender Foundation\Blender\5.3\extensions\user_default\Arma3ObjectBuilder"
New-Item -ItemType Directory -Force "$job\ext\user_default" | Out-Null
Copy-Item -Recurse -Force $a3ob "$job\ext\user_default\"
$env:BLENDER_USER_EXTENSIONS = "$job\ext"
& "$pipe\runtime\blender\blender.exe" -b --factory-startup --python-exit-code 1 -P "$job\build_p3d.py" -- <arguments>
```

`$pipe` is set in section 1. In the script, enable the add-on after any `read_factory_settings` call, because that call turns it off:

```python
import addon_utils, bpy

bpy.ops.wm.read_factory_settings(use_empty=True)
if addon_utils.enable("bl_ext.user_default.Arma3ObjectBuilder", default_set=True) is None:
    raise RuntimeError("A3OB did not load")
```

`default_set=True` is required. Without it the add-on's `register()` fails with a `KeyError`.

### Building a new P3D

1. Import the model. Unparent meshes while keeping their world position, then apply location, rotation and scale.
2. Join only what does not move. Moving parts keep their own vertex groups, which become selections.
3. Triangulate faces with more than four corners. P3D allows only triangles and quads.
4. Make one mesh object per LOD and set `obj.a3ob_properties_object`: `is_a3_lod = True`, `lod` (a number as text) and `resolution`. Common `lod` values: `0` visual, `1` View Gunner, `2` View Pilot, `4` shadow, `6` Geometry, `8` PhysX, `9` Memory, `10` Land Contact, `13` Hit Points, `14` View Geometry, `15` Fire Geometry.
5. Set material paths in `mat.a3ob_properties_material`: `texture_type = 'TEX'`, `texture_path` and `material_path`. Stop with an error on a material that has no mapping.
6. Add named properties through `a3ob_properties_object.properties`. Store Geometry mass per vertex in the float layer `a3ob_mass`.
7. Set an active object, then call `bpy.ops.a3ob.export_p3d(filepath=...)`. Without an active object the export fails.
8. Read the output file back and check it (section 5). `FINISHED` alone is not proof: the add-on also returns it when there was nothing to export.

Simple boxes or cylinders are good shadow and collision shapes for small props, but not for a whole vehicle. Decimated copies can serve as lower visual LODs if the silhouette, UVs and selections survive.

### Editing with import and export

`bpy.ops.a3ob.import_p3d(filepath=..., absolute_paths=False, additional_data={'NORMALS','FLAGS','PROPS','MASS','SELECTIONS','UV','MATERIALS'})` opens a P3D for editing. Export with `relative_paths=False` so existing paths stay as they are.

An unchanged copy of `kolmiabv_abv.p3d` was imported and exported this way on 2026-12-26. All 14 LODs kept their points, faces, selections, proxies, named properties, materials and total mass. Two things did change:

- **Normals.** In the visual LODs a small share of normals moved by more than 5 degrees, at most 38. LOD 1 went from about 25,000 to 48,900 stored normals. Check shading in the game.
- **UVs** in the Geometry, PhysX, View Geometry and Fire Geometry LODs, which should not matter.

The result has not been tested in the game. For a small change, prefer editing only the affected LOD.

Object Builder is the manual alternative. If P3D export is impossible in a session, deliver the BLEND file with a list of the remaining steps, and do not report the P3D as done.

### Textures

`ImageToPAA\ImageToPAA.exe` in Arma 3 Tools converts PNG or TGA to PAA. Use it only when kolmipilot asks for PAA files.

---

## 7. Workflow

1. Write down the dimensions and their source, front, origin, moving parts, triangle budget per LOD, and required selections and memory points. Mark guesses.
2. Build the shape without textures. Check it with `glb` and `studio`, and look at the renders yourself.
3. Get the shape right before UVs, textures and lower LODs. After three failed corrections, stop and review the assumptions.
4. Create the Arma LODs, selections and points, and export to P3D (section 6).
5. Update `model.cfg`, RVMAT and config when needed.
6. Run `hemtt check`. It does not show whether the model looks or moves correctly.
7. Test in the game: size, front, normals, shadow, LOD changes, animations, collision and hits, as far as the change affects them. If you could not test, say so and list what kolmipilot should check.

---

## 8. Sources and licences

- Keep recipes, scripts and BLEND files, not just the P3D. Ask kolmipilot where to store them. Do not leave the only copy in a temporary folder.
- Do not commit extracted third-party source models. The ABV is based on rran81's model, used with permission and on condition of credit. Parts taken from the ABV carry the same condition; see section 3 of `SPECIFICATION.md`.
- Record any new third-party model or texture in `THIRD-PARTY-NOTICES.md` before it enters `addons/`.
- The pipeline's own examples and reference models are samples, not assets for this mod.
