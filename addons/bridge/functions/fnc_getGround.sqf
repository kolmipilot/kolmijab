#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Finds the height of the ground or of a solid object on it.
 *
 * Arguments:
 * 0: Position ASL <ARRAY>
 * 1: Object to ignore <OBJECT>
 *
 * Return Value:
 * Height ASL <NUMBER>
 *
 * Example:
 * [getPosASL player, player] call kolmijab_bridge_fnc_getGround
 *
 * Public: No
 */

params ["_position", "_ignored"];
_position params ["_x", "_y", "_z"];

private _terrain = getTerrainHeightASL [_x, _y];
private _hits = lineIntersectsSurfaces [
    [_x, _y, (_z max _terrain) + 2],
    [_x, _y, _terrain - 1],
    _ignored, objNull, true, 1, "ROADWAY", "GEOM"
];
if (_hits isEqualTo []) exitWith {_terrain};

_terrain max (_hits select 0 select 0 select 2)
