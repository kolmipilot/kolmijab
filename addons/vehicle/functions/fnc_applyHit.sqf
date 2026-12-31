#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Damages the part that was hit, by how deep the projectile goes through steel and how thick the plate is there. The numbers
 * stand in the config of the vehicle. Every hit also counts for the whole vehicle, which is destroyed once that sum is full.
 * Must run where the vehicle is local.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Place of the hit in the vehicle <ARRAY>
 * 2: Direction of the projectile in the vehicle <ARRAY>
 * 3: Components of the fire geometry that were hit, in lower case <ARRAY>
 * 4: Millimetres of steel the projectile goes through <NUMBER>
 * 5: Shooter <OBJECT>
 * 6: Instigator <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, [1.8, 0, -1], [-1, 0, 0], [], 300, objNull, objNull] call kolmijab_vehicle_fnc_applyHit
 *
 * Public: No
 */

params ["_vehicle", "_place", "_direction", "_components", "_depth", "_shooter", "_instigator"];
_place params ["_x0", "_y0", "_z0"];

if (!local _vehicle || {!alive _vehicle}) exitWith {};

private _config = configOf _vehicle;

// Front, side, rear or top plate
private _face = switch (true) do {
    case (_direction select 2 < -0.7): {3};
    case (abs (_direction select 0) > abs (_direction select 1)): {1};
    case (_direction select 1 < 0): {0};
    default {2};
};

// Turret, plow and the like have their own plates, the rest is hull
private _zones = getArray (_config >> QGVAR(zones));
private _zone = _zones findIf {
    _x params ["_component", "", "", ["_height", 1000]];
    _z0 > _height || {_components findIf {_component in _x} != -1}
};
private _isHull = _zone == -1;
private _plates = if (_isHull) then {getArray (_config >> QGVAR(plates))} else {_zones select _zone select 2};
private _left = (_depth - (_plates select _face)) max 0;
private _part = _left / PART_DEPTH;
private _whole = (_left / WHOLE_DEPTH) ^ WHOLE_POWER;
if (_depth >= SHAPED_MIN_DEPTH) then {
    // However thick the plate, a part takes three hits of an RPG-7 or two of an NLAW at most
    private _strength = 0 max ((_depth - 300) / 100) min 1;
    _part = _part max linearConversion [0, 1, _strength, 0.34, 0.5];
    _whole = _whole max linearConversion [0, 1, _strength, 0.145, 0.335];
};
if (_whole <= 0) exitWith {};

private _damages = [];
if (_isHull) then {
    private _isRear = _y0 < getNumber (_config >> QGVAR(engineEnd));
    switch (true) do {
        case (_face == 2): {_damages = [["HitEngine", _part]]};
        case (_face == 3 && _isRear): {_damages = [["HitEngine", _part]]};
        case (_face == 1): {
            private _isLow = _z0 < getNumber (_config >> QGVAR(trackTop));
            _damages = [["HitHull", _part], [["HitRTrack", "HitLTrack"] select (_x0 < 0), _part * ([0.5, 1] select _isLow)]];
            if (_isRear) then {_damages pushBack ["HitEngine", _part]};
        };
        default {_damages = [["HitHull", _part]]};
    };
} else {
    _damages = [[_zones select _zone select 1, _part]];
};

// Behind a broken part, the hull takes the hit
private _main = _damages select 0 select 0;
if (_main != "HitHull" && {_vehicle getHitPointDamage _main >= PART_BROKEN}) then {
    _damages pushBack ["HitHull", _part];
};

private _sum = [_vehicle] call FUNC(getWholeDamage);
{
    _x params ["_hitPoint", "_added"];
    private _most = [1, PART_BROKEN] select (_hitPoint in ["HitHull", "HitEngine"]); // The game blows the vehicle up above that
    private _damage = _vehicle getHitPointDamage _hitPoint;
    _vehicle setHitPointDamage [_hitPoint, _damage max (_most min (_damage + _added)), true, _shooter, _instigator];
} forEach _damages;

// Whoever sits closest behind the plate is wounded
if (_left > 0) then {
    private _near = ((crew _vehicle) select {alive _x}) apply {[(_vehicle worldToModel ASLToAGL getPosASL _x) distance _place, _x]};
    _near = _near select {_x select 0 < WOUND_DISTANCE};
    if (_near isEqualTo []) exitWith {};
    private _closest = selectMin (_near apply {_x select 0});
    private _unit = _near select (_near findIf {_x select 0 == _closest}) select 1;
    [QGVAR(woundUnit), [_unit, WOUND_MAX * (_part min 1), _instigator], _unit] call CBA_fnc_targetEvent;
};
TRACE_5("hit",_place,_depth,_damages,_whole,_sum);

[_vehicle, _sum + _whole, _shooter, _instigator] call FUNC(setWholeDamage);
