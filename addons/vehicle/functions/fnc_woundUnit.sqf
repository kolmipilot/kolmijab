#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Wounds a crew member, but never kills. Must run where the unit is local.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Damage, 0 to 1 <NUMBER>
 * 2: Instigator <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, 0.3, objNull] call kolmijab_vehicle_fnc_woundUnit
 *
 * Public: No
 */

params ["_unit", "_damage", "_instigator"];

if (!local _unit || {!alive _unit} || {!isDamageAllowed _unit}) exitWith {};

if (!isNil "ace_medical_fnc_addDamageToUnit" && {missionNamespace getVariable ["ace_medical_enabled", false]}) exitWith {
    [_unit, _damage, selectRandom ["LeftArm", "RightArm", "LeftLeg", "RightLeg"], "shell", _instigator] call ace_medical_fnc_addDamageToUnit;
};
_unit setDamage ((damage _unit + _damage) min 0.9 max damage _unit);
