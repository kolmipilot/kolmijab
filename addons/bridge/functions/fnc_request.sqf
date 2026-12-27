#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Asks the server to lay a bridge, pick one up or bring the launcher back.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 * 2: Motion, see script_component.hpp <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player, "lay"] call kolmijab_bridge_fnc_request
 *
 * Public: No
 */

params ["_vehicle", "_unit", "_motion"];

[QGVAR(request), [_vehicle, _unit, _motion]] call CBA_fnc_serverEvent;
