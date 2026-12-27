#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Writes the current values on the commander's screen.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player] call kolmijab_vehicle_fnc_updateCommanderScreen
 *
 * Public: No
 */

params ["_vehicle"];

private _display = uiNamespace getVariable [QGVAR(commanderScreen), displayNull];
if (isNull _display) exitWith {};

private _phase = _vehicle animationSourcePhase getText (configOf _vehicle >> QEGVAR(bridge,launch));

(_display displayCtrl IDC_BRIDGE) ctrlSetText ([_vehicle] call EFUNC(bridge,getState));
(_display displayCtrl IDC_LAUNCHER) ctrlSetText format ["%1%2", round (_phase * 100), "%"];
(_display displayCtrl IDC_SLOPE) ctrlSetText format ["%1°", round asin (vectorDir _vehicle select 2)];
(_display displayCtrl IDC_ROLL) ctrlSetText format ["%1°", round abs asin (vectorSide _vehicle select 2)];
(_display displayCtrl IDC_HEADING) ctrlSetText format ["%1°", [round getDir _vehicle % 360, 3] call CBA_fnc_formatNumber];
(_display displayCtrl IDC_SPEED) ctrlSetText format ["%1 km/h", round abs speed _vehicle];
displayUpdate _display;
