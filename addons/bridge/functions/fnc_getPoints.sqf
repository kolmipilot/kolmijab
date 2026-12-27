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

getArray (configOf _vehicle >> QGVAR(points)) apply {
    _vehicle modelToWorldWorld (_vehicle selectionPosition [_x, "Memory"])
}
