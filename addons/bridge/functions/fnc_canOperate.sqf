#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks whether a unit may work the launcher of a vehicle now, whatever the bridge does.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * Can operate <BOOL>
 *
 * Example:
 * [vehicle player, player] call kolmijab_bridge_fnc_canOperate
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_unit", objNull, [objNull]]];

alive _vehicle
&& {alive _unit}
&& {_unit in [driver _vehicle, _vehicle turretUnit [0]]}
&& {isText (configOf _vehicle >> QGVAR(object))}
