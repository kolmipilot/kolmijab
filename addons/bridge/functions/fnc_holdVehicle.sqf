#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Keeps a vehicle from driving off while the launcher works. Must run where the vehicle is local.
 * The engine's limiter only affects player drivers.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Hold the vehicle <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, true] call kolmijab_bridge_fnc_holdVehicle
 *
 * Public: No
 */

params ["_vehicle", "_hold"];

if (!local _vehicle) exitWith {};

_vehicle setCruiseControl [[0, -1] select _hold, false]; // Below 0 it cannot drive forward, 0 turns the limiter off
