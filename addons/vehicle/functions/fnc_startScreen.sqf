#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Keeps the screens of a vehicle up to date while the player sits in it. Local, the screens are only drawn from inside.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player] call kolmijab_vehicle_fnc_startScreen
 *
 * Public: No
 */

params ["_vehicle"];

if (getNumber (configOf _vehicle >> QGVAR(hasScreens)) isNotEqualTo 1) exitWith {};

[{
    params ["_vehicle", "_handle"];

    private _player = call CBA_fnc_currentUnit;
    if (!alive _vehicle || {objectParent _player isNotEqualTo _vehicle}) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
    };

    if (_player isEqualTo driver _vehicle) then {
        [_vehicle] call FUNC(updateDriverScreen);
    };
    if (_player isEqualTo (_vehicle turretUnit [0])) then {
        [_vehicle] call FUNC(updateCommanderScreen);
    };
}, SCREEN_INTERVAL, _vehicle] call CBA_fnc_addPerFrameHandler;
