#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks whether a unit may stop the launcher and bring it back.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * Can cancel <BOOL>
 *
 * Example:
 * [vehicle player, player] call kolmijab_bridge_fnc_canCancel
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_unit", objNull, [objNull]]];

([_vehicle, _unit] call FUNC(canOperate))
&& {_vehicle getVariable [QGVAR(motion), ""] in [MOTION_LAY, MOTION_PICK_UP]}
