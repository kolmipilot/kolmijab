#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks whether a unit may start laying the bridge.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * Can lay the bridge <BOOL>
 *
 * Example:
 * [vehicle player, player] call kolmijab_bridge_fnc_canLay
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_unit", objNull, [objNull]]];

([_vehicle, _unit] call FUNC(canOperate))
&& {_vehicle getVariable [QGVAR(loaded), true]}
&& {_vehicle getVariable [QGVAR(motion), ""] isEqualTo ""}
