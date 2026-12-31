#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Keeps the damage of the game away from hits that applyHit takes care of, and limits what a mine does. Splinters, high
 * explosive, fire and falls stay with the game.
 *
 * Arguments:
 * As in the event HandleDamage
 *
 * Return Value:
 * Damage of the part, nil to leave it to the game <NUMBER or NIL>
 *
 * Example:
 * _this call kolmijab_vehicle_fnc_handleDamage
 *
 * Public: No
 */

params ["_vehicle", "", "_damage", "_shooter", "_ammo", "_index", "_instigator", "_hitPoint"];

if (_ammo isEqualTo "" || {!local _vehicle}) exitWith {nil};
_hitPoint = toLowerANSI _hitPoint;
if !(_hitPoint in ["", PARTS]) exitWith {nil};

private _kind = ([_ammo] call FUNC(getAmmoData)) select 0;
if (_kind == AMMO_OTHER) exitWith {nil};

private _current = if (_index < 0) then {damage _vehicle} else {_vehicle getHitIndex _index};
if (_kind != AMMO_MINE) exitWith {_current};

// The game calls this several times for one mine
(_vehicle getVariable [QGVAR(mine), [-1, 0]]) params ["_time", "_hull"];
if (CBA_missionTime > _time + MINE_TIME) then {
    _hull = _vehicle getHitPointDamage "HitHull";
    _vehicle setVariable [QGVAR(mine), [CBA_missionTime, _hull]];
    [LINKFUNC(setWholeDamage), [_vehicle, ([_vehicle] call FUNC(getWholeDamage)) + MINE_WHOLE, _shooter, _instigator]] call CBA_fnc_execNextFrame;
};
switch (_hitPoint) do {
    case "hithull": {
        if (_damage < _current + 0.01) exitWith {_current};
        (_damage max (_hull + MINE_HULL_MIN)) min (_hull + MINE_HULL) min PART_BROKEN max _current
    };
    case "hitltrack";
    case "hitrtrack";
    case "hitplow": {nil};
    default {_current};
}
