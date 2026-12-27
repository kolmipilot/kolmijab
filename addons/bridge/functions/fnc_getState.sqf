#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Describes what the bridge of a vehicle is doing, for its screen.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * Text <STRING>
 *
 * Example:
 * [vehicle player] call kolmijab_bridge_fnc_getState
 *
 * Public: No
 */

params ["_vehicle"];

switch (_vehicle getVariable [QGVAR(motion), ""]) do {
    case MOTION_LAY: {LLSTRING(StateLaying)};
    case MOTION_PICK_UP: {LLSTRING(StatePickingUp)};
    case MOTION_STOW: {LLSTRING(StateStowing)};
    default {[LLSTRING(StateEmpty), LLSTRING(StateLoaded)] select (_vehicle getVariable [QGVAR(loaded), true])};
}
