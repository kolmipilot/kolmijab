#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks whether a unit may start to pick up a bridge that lies in front of the vehicle.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * Can pick up a bridge <BOOL>
 *
 * Example:
 * [vehicle player, player] call kolmijab_bridge_fnc_canPickUp
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_unit", objNull, [objNull]]];

([_vehicle, _unit] call FUNC(canOperate))
&& {!(_vehicle getVariable [QGVAR(loaded), true])}
&& {_vehicle getVariable [QGVAR(motion), ""] isEqualTo ""}
&& {([_vehicle] call FUNC(findBridge)) isNotEqualTo []}
