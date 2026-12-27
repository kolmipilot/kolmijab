#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Moves the launcher and watches it until it has arrived. Runs on the server.
 * A vehicle that moves away meanwhile brings the launcher back.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Motion, see script_component.hpp <STRING>
 * 2: Phase of the pitch source with the bridge down <NUMBER> (default: 0)
 * 3: Bridge to pick up <OBJECT> (default: objNull)
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, "lay", 0] call kolmijab_bridge_fnc_startMotion
 *
 * Public: No
 */

params ["_vehicle", "_motion", ["_pitch", 0], ["_bridge", objNull]];
TRACE_4("startMotion",_vehicle,_motion,_pitch,_bridge);

private _config = configOf _vehicle;
private _launch = getText (_config >> QGVAR(launch));
private _pitchSource = getText (_config >> QGVAR(pitch));
private _target = parseNumber (_motion isNotEqualTo MOTION_STOW);

// Without the bridge the launcher comes back fast, and the vehicle can drive off meanwhile
private _isFree = _motion isEqualTo MOTION_STOW && {!(_vehicle getVariable [QGVAR(loaded), true])};
private _time = [GVAR(layTime), GVAR(stowTime)] select _isFree;
private _speed = ANIMATION_PERIOD / _time;

_vehicle setVariable [QGVAR(motion), _motion, true];
if (_motion isEqualTo MOTION_PICK_UP) then { // The bridge comes back over the hatch
    {
        if ([_vehicle, _x] call FUNC(isHatchBlocked) && {isTurnedOut _x}) then {
            [QGVAR(turnIn), [_vehicle, _x], _x] call CBA_fnc_targetEvent;
        };
    } forEach crew _vehicle;
};
[QGVAR(holdVehicle), [_vehicle, !_isFree], _vehicle] call CBA_fnc_targetEvent;
_vehicle animateSource [_launch, _target, _speed];
if (_target isEqualTo 0) then {
    _vehicle animateSource [_pitchSource, 0, _speed];
};

// A newer motion makes the handler of the older one stop
private _id = (_vehicle getVariable [QGVAR(motionId), 0]) + 1;
_vehicle setVariable [QGVAR(motionId), _id];

[{
    params ["_args", "_handle"];
    _args params ["_vehicle", "_motion", "_pitch", "_bridge", "_id", "_position", "_endTime", "_isPitched", "_launch", "_pitchSource", "_target", "_speed"];

    if (!alive _vehicle || {_vehicle getVariable [QGVAR(motionId), 0] isNotEqualTo _id}) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
    };

    if (_motion isNotEqualTo MOTION_STOW && {getPosWorld _vehicle distance _position > MAX_MOVE}) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
        {
            [QGVAR(notify), [LSTRING(Moved), []], _x] call CBA_fnc_targetEvent;
        } forEach ([driver _vehicle, _vehicle turretUnit [0]] select {isPlayer _x});
        [_vehicle, MOTION_STOW] call FUNC(startMotion);
    };

    // The slope of the banks is added while the bridge opens, clear of the vehicle
    private _phase = _vehicle animationSourcePhase _launch;
    if (!_isPitched && {_target isEqualTo 1} && {_phase > PITCH_PHASE}) then {
        _args set [7, true];
        _vehicle animateSource [_pitchSource, _pitch, _speed];
    };

    // The time limit helps if a server does not move the animation itself
    if (abs (_phase - _target) > 0.001 && {CBA_missionTime < _endTime}) exitWith {};

    [_handle] call CBA_fnc_removePerFrameHandler;
    [_vehicle, _motion, _bridge] call FUNC(finishMotion);
}, CHECK_INTERVAL, [
    _vehicle, _motion, _pitch, _bridge, _id, getPosWorld _vehicle,
    CBA_missionTime + _time * 1.2 + 2, false,
    _launch, _pitchSource, _target, _speed
]] call CBA_fnc_addPerFrameHandler;
