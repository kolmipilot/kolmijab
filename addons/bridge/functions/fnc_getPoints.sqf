#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Finds where the two ends of the laid bridge are for a vehicle, in its own plane.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * Near and far end, positions ASL <ARRAY>
 *
 * Example:
 * [vehicle player] call kolmijab_bridge_fnc_getPoints
 *
 * Public: No
 */

params ["_vehicle"];

private _config = configOf _vehicle;
private _near = _vehicle selectionPosition [getText (_config >> QGVAR(near)), "Memory"];

[_near, _near vectorAdd [0, getNumber (_config >> QGVAR(length)), 0]] apply {_vehicle modelToWorldWorld _x}
