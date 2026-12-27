#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks whether the bridge can be laid in front of a vehicle and works out how it would lie.
 * The ends rest on the ground, or on what stands on it.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * Stringtable key of the problem or "", middle position ASL, direction, up, phase of the pitch source <ARRAY>
 *
 * Example:
 * [vehicle player] call kolmijab_bridge_fnc_checkGround
 *
 * Public: No
 */

params ["_vehicle"];

private _maxPitch = getNumber (configOf _vehicle >> QGVAR(maxPitch));
([_vehicle] call FUNC(getPoints)) params ["_near", "_far"];
private _along = vectorNormalized (_far vectorDiff _near);
private _side = vectorNormalized (_along vectorCrossProduct [0, 0, 1]);

// The highest ground under the width of the bridge carries it
private _ends = [_near, _far] apply {
    private _end = +_x;
    private _heights = [-TREAD_OFFSET, 0, TREAD_OFFSET] apply {[_end vectorAdd (_side vectorMultiply _x), _vehicle] call FUNC(getGround)};
    _end set [2, selectMax _heights];
    _end
};
_ends params ["_start", "_end"];

private _direction = vectorNormalized (_end vectorDiff _start);
private _up = _side vectorCrossProduct _direction;
private _middle = _start vectorAdd (_direction vectorMultiply (BRIDGE_LENGTH / 2));
private _local = _vehicle vectorWorldToModel _direction;
private _pitch = (_local select 2) atan2 (_local select 1);

private _problem = switch (true) do {
    case (abs asin (vectorSide _vehicle select 2) > MAX_ROLL): {LSTRING(Tilted)};
    case (_ends findIf {(_x select 2) < MIN_HEIGHT} != -1): {LSTRING(Water)};
    case (abs _pitch > _maxPitch): {LSTRING(TooSteep)};
    case (abs ((_start select 2) - (_near select 2)) > MAX_STEP): {LSTRING(Uneven)};
    case ([_middle, (_direction select 0) atan2 (_direction select 1), _vehicle] call FUNC(isOccupied)): {LSTRING(Occupied)};
    default {
        private _isBlocked = false;
        for "_distance" from 1.6 to (BRIDGE_LENGTH - 1.6) step 1.6 do {
            private _point = _start vectorAdd (_direction vectorMultiply _distance);
            {
                private _position = _point vectorAdd (_side vectorMultiply _x);
                if (([_position, _vehicle] call FUNC(getGround)) > (_position select 2) + MAX_BUMP) exitWith {_isBlocked = true};
            } forEach [-TREAD_OFFSET, TREAD_OFFSET];
            if (_isBlocked) exitWith {};
        };
        ["", LSTRING(Blocked)] select _isBlocked
    };
};

[_problem, _middle, _direction, _up, -_pitch / _maxPitch]
