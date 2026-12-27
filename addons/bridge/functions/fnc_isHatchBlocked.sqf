#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks whether a unit has to stay in because the bridge lies, or is about to lie, over its hatch.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * Has to stay in <BOOL>
 *
 * Example:
 * [vehicle player, player] call kolmijab_bridge_fnc_isHatchBlocked
 *
 * Public: No
 */

params ["_vehicle", "_unit"];

private _turret = getArray (configOf _vehicle >> QGVAR(hatchTurret));

_turret isNotEqualTo []
&& {_unit isEqualTo (_vehicle turretUnit _turret)}
&& {
    _vehicle getVariable [QGVAR(loaded), true]
    || {_vehicle getVariable [QGVAR(motion), ""] isEqualTo MOTION_PICK_UP}
}
