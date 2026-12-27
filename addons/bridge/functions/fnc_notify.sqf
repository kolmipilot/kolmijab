#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Shows a message about the bridge to the player.
 *
 * Arguments:
 * 0: Stringtable key <STRING>
 * 1: Values for the message, stringtable keys are translated <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["STR_KOLMIJAB_Bridge_Stop", []] call kolmijab_bridge_fnc_notify
 *
 * Public: No
 */

params ["_message", ["_arguments", []]];

private _values = _arguments apply {if (isLocalized _x) then {localize _x} else {_x}};
[[format ([localize _message] + _values)], true] call CBA_fnc_notify;
