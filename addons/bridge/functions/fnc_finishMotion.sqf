#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Puts the bridge down or takes it on once the launcher has arrived. Runs on the server.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Motion, see script_component.hpp <STRING>
 * 2: Bridge to pick up <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, "lay", objNull] call kolmijab_bridge_fnc_finishMotion
 *
 * Public: No
 */

params ["_vehicle", "_motion", "_bridge"];
TRACE_3("finishMotion",_vehicle,_motion,_bridge);

private _gone = getText (configOf _vehicle >> QGVAR(gone));

switch (_motion) do {
    case MOTION_LAY: {
        // The place can have changed since the start
        ([_vehicle] call FUNC(checkGround)) params ["_problem", "_middle", "_direction", "_up"];
        if (_problem isNotEqualTo "") exitWith {
            {
                [QGVAR(notify), [_problem, []], _x] call CBA_fnc_targetEvent;
            } forEach ([driver _vehicle, _vehicle turretUnit [0]] select {isPlayer _x});
        };

        [_vehicle, _middle, _direction, _up] call FUNC(createBridge);
        _vehicle animateSource [_gone, 1, true];
        _vehicle setVariable [QGVAR(loaded), false, true];
    };
    case MOTION_PICK_UP: {
        if (!alive _bridge) exitWith {};
        [_bridge, _vehicle] call FUNC(copyPaint);
        _vehicle setVariable [QGVAR(bridgeDamage), damage _bridge];
        _vehicle animateSource [_gone, 0, true];
        deleteVehicle _bridge;
        _vehicle setVariable [QGVAR(loaded), true, true];
    };
};

if (_motion isNotEqualTo MOTION_STOW) exitWith {
    [_vehicle, MOTION_STOW] call FUNC(startMotion);
};

_vehicle setVariable [QGVAR(motion), "", true];
if (_vehicle getVariable [QGVAR(loaded), true]) then { // Without the bridge it was let go at the start
    [QGVAR(holdVehicle), [_vehicle, false], _vehicle] call CBA_fnc_targetEvent;
};
