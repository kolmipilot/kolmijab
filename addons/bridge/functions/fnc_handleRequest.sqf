#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks a request of the crew and starts the launcher. Runs on the server.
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
 * [vehicle player, player, "lay"] call kolmijab_bridge_fnc_handleRequest
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_unit", objNull, [objNull]], ["_motion", "", [""]]];
TRACE_3("handleRequest",_vehicle,_unit,_motion);

private _notify = {
    params ["_message", ["_arguments", []]];
    [QGVAR(notify), [_message, _arguments], _unit] call CBA_fnc_targetEvent;
};

if (_motion isEqualTo MOTION_STOW) exitWith {
    if !([_vehicle, _unit] call FUNC(canCancel)) exitWith {};
    [_vehicle, MOTION_STOW] call FUNC(startMotion);
};

private _isAllowed = switch (_motion) do {
    case MOTION_LAY: {[_vehicle, _unit] call FUNC(canLay)};
    case MOTION_PICK_UP: {[_vehicle, _unit] call FUNC(canPickUp)};
    default {false};
};
if (!_isAllowed) exitWith {};

private _damage = _vehicle getHitPointDamage getText (configOf _vehicle >> QGVAR(hitPoint));
if (!isNil "_damage" && {_damage >= MAX_DAMAGE}) exitWith {[LSTRING(LauncherBroken)] call _notify};
if (!isEngineOn _vehicle) exitWith {[LSTRING(EngineOff)] call _notify};
if (abs speed _vehicle > MAX_SPEED) exitWith {[LSTRING(Stop)] call _notify};

if (_motion isEqualTo MOTION_LAY) exitWith {
    ([_vehicle] call FUNC(checkGround)) params ["_problem", "", "", "", "_pitch"];
    if (_problem isNotEqualTo "") exitWith {[_problem] call _notify};
    [_vehicle, _motion, _pitch] call FUNC(startMotion);
};

([_vehicle] call FUNC(findBridge)) params ["_bridge", "_right", "_forward", "_turn", "_pitch"];
if (abs _right > MAX_OFFSET_SIDE || {abs _forward > MAX_OFFSET_FORWARD} || {abs _turn > MAX_OFFSET_TURN}) exitWith {
    [LSTRING(NotAligned), [
        (abs _forward) toFixed 1, [LSTRING(Backward), LSTRING(Forward)] select (_forward > 0),
        (abs _right) toFixed 1, [LSTRING(Left), LSTRING(Right)] select (_right > 0),
        (abs _turn) toFixed 0, [LSTRING(Left), LSTRING(Right)] select (_turn > 0)
    ]] call _notify;
};
if (abs _pitch > 1) exitWith {[LSTRING(TooSteep)] call _notify};
if ([getPosWorld _bridge, getDir _bridge, _vehicle] call FUNC(isOccupied)) exitWith {[LSTRING(Occupied)] call _notify};

[_vehicle, _motion, _pitch, _bridge] call FUNC(startMotion);
