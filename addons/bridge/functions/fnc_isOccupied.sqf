#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks whether people or vehicles are in the place of a bridge.
 *
 * Arguments:
 * 0: Middle of the bridge, position ASL <ARRAY>
 * 1: Direction in degrees <NUMBER>
 * 2: Vehicle to ignore <OBJECT>
 *
 * Return Value:
 * Is occupied <BOOL>
 *
 * Example:
 * [getPosASL cursorObject, getDir cursorObject, vehicle player] call kolmijab_bridge_fnc_isOccupied
 *
 * Public: No
 */

params ["_middle", "_direction", "_ignored"];

private _position = ASLToAGL _middle;
(_position nearEntities [["CAManBase", "LandVehicle"], BRIDGE_LENGTH]) findIf {
    _x isNotEqualTo _ignored
    && {alive _x}
    && {_x inArea [_position, BRIDGE_WIDTH / 2, BRIDGE_LENGTH / 2, _direction, true]}
} != -1
