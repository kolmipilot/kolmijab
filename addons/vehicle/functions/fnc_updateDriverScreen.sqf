#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Writes the current values on the driver's screen.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player] call kolmijab_vehicle_fnc_updateDriverScreen
 *
 * Public: No
 */

params ["_vehicle"];

private _display = uiNamespace getVariable [QGVAR(driverScreen), displayNull];
if (isNull _display) exitWith {};

private _rpm = [0, round ((_vehicle animationSourcePhase "rpm") / 10) * 10] select isEngineOn _vehicle;
private _fuel = fuel _vehicle;

(_display displayCtrl IDC_SPEED) ctrlSetText str round abs speed _vehicle;
(_display displayCtrl IDC_RPM) ctrlSetText str _rpm;
(_display displayCtrl IDC_HEADING) ctrlSetText format ["%1°", [round getDir _vehicle % 360, 3] call CBA_fnc_formatNumber];
(_display displayCtrl IDC_FUEL) ctrlSetText format ["%1%2", round (_fuel * 100), "%"];

private _fuelBar = _display displayCtrl IDC_FUEL_BAR;
private _position = ctrlPosition _fuelBar;
_position set [2, BAR_WIDTH * _fuel];
_fuelBar ctrlSetPosition _position;
_fuelBar ctrlSetBackgroundColor ([[COLOR_OK], [COLOR_BAD]] select (_fuel < 0.15));
_fuelBar ctrlCommit 0;

{
    _x params ["_idc", "_hitPoint"];
    private _damage = _vehicle getHitPointDamage _hitPoint;
    private _state = [[_damage >= 0.9, 2], [_damage >= 0.3, 1], [true, 0]] select {_x select 0} select 0 select 1;
    private _control = _display displayCtrl _idc;
    _control ctrlSetText ([LLSTRING(Ok), LLSTRING(Damaged), LLSTRING(Broken)] select _state);
    _control ctrlSetTextColor ([[COLOR_OK], [COLOR_WARN], [COLOR_BAD]] select _state);
} forEach [[IDC_ENGINE, "HitEngine"], [IDC_TRACK_L, "HitLTrack"], [IDC_TRACK_R, "HitRTrack"]];

(_display displayCtrl IDC_BRIDGE) ctrlSetText ([_vehicle] call EFUNC(bridge,getState));
displayUpdate _display;
