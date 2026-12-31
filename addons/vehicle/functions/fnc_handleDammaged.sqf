#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Destroys the vehicle once its hull is broken. The engine by itself leaves that to chance.
 * With ACE vehicle damage the hull never gets that far, there ACE decides what becomes of the vehicle.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Selection (not used) <STRING>
 * 2: Damage <NUMBER>
 * 3: Hit index (not used) <NUMBER>
 * 4: Hit point <STRING>
 * 5: Shooter <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, "hit_hull", 1, 0, "HitHull", objNull] call kolmijab_vehicle_fnc_handleDammaged
 *
 * Public: No
 */

params ["_vehicle", "", "_damage", "", "_hitPoint", "_shooter"];

if (!local _vehicle || {!alive _vehicle} || _damage < MAX_HULL_DAMAGE || _hitPoint != "HitHull") exitWith {};
TRACE_3("hull broken",_vehicle,_damage,_shooter);

// Only the server can name the one who did it
[QGVAR(destroy), [_vehicle, _shooter, _shooter]] call CBA_fnc_serverEvent;
