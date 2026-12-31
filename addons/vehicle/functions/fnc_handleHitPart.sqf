#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Finds out where a projectile has hit the vehicle and tells the machine that owns the vehicle. The game runs this event only
 * on the machine of the shooter, and it is the only one that knows the place of a hit.
 *
 * Arguments:
 * Parts that were hit, as in the event HitPart <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * _this call kolmijab_vehicle_fnc_handleHitPart
 *
 * Public: No
 */

private _index = _this findIf {_x select 10};
if (_index == -1) exitWith {};
(_this select _index) params ["_vehicle", "_shooter", "_projectile", "_position", "_velocity", "_components", "_ammo", "", "", "", "", ["_instigator", objNull]];
if (!alive _vehicle) exitWith {};

private _class = _ammo param [4, ""];
([_class] call FUNC(getAmmoData)) params ["_kind", "_depth", "_jet"];
if !(_kind in [AMMO_SHAPED, AMMO_KINETIC]) exitWith {};

if (_kind == AMMO_KINETIC) then {
    _depth = _depth * vectorMagnitude _velocity;
};
if (_depth < MIN_DEPTH) exitWith {};

// The jet of a rocket that was counted already, or a projectile on its way through the vehicle
(_vehicle getVariable [QGVAR(lastHit), ["", -1, []]]) params ["_lastJet", "_lastTime", "_projectiles"];
if (_class isEqualTo _lastJet && {CBA_missionTime < _lastTime + JET_TIME}) exitWith {};
_projectiles = _projectiles select {!isNull _x};
if (_projectile in _projectiles) exitWith {};
_vehicle setVariable [QGVAR(lastHit), [_jet, CBA_missionTime, _projectiles + [_projectile]]];

[QGVAR(hit), [
    _vehicle,
    _vehicle worldToModel ASLToAGL _position,
    _vehicle vectorWorldToModel vectorNormalized _velocity,
    _components apply {toLowerANSI _x},
    _depth,
    _shooter,
    _instigator
], _vehicle] call CBA_fnc_targetEvent;
