#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Finds the laid bridge in front of a vehicle and how far the vehicle is from the place where it can pick it up.
 * The bridge can be picked up from both ends.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * Bridge, metres to the right, metres forward, degrees to turn right, phase of the pitch source. Empty without a bridge <ARRAY>
 *
 * Example:
 * [vehicle player] call kolmijab_bridge_fnc_findBridge
 *
 * Public: No
 */

params ["_vehicle"];

private _config = configOf _vehicle;
private _near = ([_vehicle] call FUNC(getPoints)) select 0;
private _results = [];

{
    private _bridge = _x;
    if (!alive _bridge) then {continue};
    private _tips = ["tip_a", "tip_b"] apply {_bridge modelToWorldWorld (_bridge selectionPosition [_x, "Memory"])};
    if ((_tips select 1) distance _near < (_tips select 0) distance _near) then {reverse _tips};
    _tips params ["_tip", "_otherTip"];

    private _offset = _vehicle vectorWorldToModel (_tip vectorDiff _near);
    private _direction = _vehicle vectorWorldToModel (vectorNormalized (_otherTip vectorDiff _tip));
    _results pushBack [
        vectorMagnitude _offset,
        [
            _bridge,
            _offset select 0,
            _offset select 1,
            (_direction select 0) atan2 (_direction select 1),
            -((_direction select 2) atan2 (_direction select 1)) / getNumber (_config >> QGVAR(maxPitch))
        ]
    ];
} forEach (nearestObjects [ASLToAGL _near, [getText (_config >> QGVAR(object))], BRIDGE_LENGTH / 2 + SEARCH_DISTANCE]);

_results = _results select {(_x select 0) < SEARCH_DISTANCE};
if (_results isEqualTo []) exitWith {[]};

_results = _results apply {[_x select 0, _x select 1]};
private _shortest = selectMin (_results apply {_x select 0});
(_results select (_results findIf {(_x select 0) isEqualTo _shortest})) select 1
