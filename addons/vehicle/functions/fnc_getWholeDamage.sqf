#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Returns how close the vehicle is to being destroyed by the hits so far. Starts again once everything is repaired.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * Sum, destroyed at 1 <NUMBER>
 *
 * Example:
 * [vehicle player] call kolmijab_vehicle_fnc_getWholeDamage
 *
 * Public: No
 */

params ["_vehicle"];

(_vehicle getVariable [QGVAR(wholeDamage), [0, 0]]) params ["_sum", "_partsThen"];
getAllHitPointsDamage _vehicle params ["", "", "_damages"];
if (_sum == 0 || {selectMax _damages < 0.01}) exitWith {0};

private _parts = 0;
{_parts = _parts + _x} forEach _damages;

// Without damage to the parts at that time there is nothing to compare with
if (_partsThen < 0.01) exitWith {_sum};
_sum * (1 min (_parts / _partsThen))
