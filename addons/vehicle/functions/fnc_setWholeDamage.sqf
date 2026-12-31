#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Sets the sum of the hits so far and destroys the vehicle once it is full. Must run where the vehicle is local.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Sum, destroyed at 1 <NUMBER>
 * 2: Shooter <OBJECT>
 * 3: Instigator <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, 0.5, objNull, objNull] call kolmijab_vehicle_fnc_setWholeDamage
 *
 * Public: No
 */

params ["_vehicle", "_sum", "_shooter", "_instigator"];

// With the damage of the parts, so that repairing them also takes it down. Another machine can take the vehicle over
getAllHitPointsDamage _vehicle params ["", "", "_damages"];
private _parts = 0;
{_parts = _parts + _x} forEach _damages;
_vehicle setVariable [QGVAR(wholeDamage), [_sum, _parts], true];
if (_sum < 0.99) exitWith {};

// Only the server can name the one who did it
[QGVAR(destroy), [_vehicle, _shooter, _instigator]] call CBA_fnc_serverEvent;
