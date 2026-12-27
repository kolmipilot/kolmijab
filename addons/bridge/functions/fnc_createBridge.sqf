#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Creates the laid bridge in place of the one on the vehicle. Runs on the server.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Middle of the bridge, position ASL <ARRAY>
 * 2: Direction <ARRAY>
 * 3: Up <ARRAY>
 *
 * Return Value:
 * Bridge <OBJECT>
 *
 * Example:
 * [vehicle player, getPosASL player, [0, 1, 0], [0, 0, 1]] call kolmijab_bridge_fnc_createBridge
 *
 * Public: No
 */

params ["_vehicle", "_middle", "_direction", "_up"];

private _bridge = createVehicle [getText (configOf _vehicle >> QGVAR(object)), [0, 0, 0], [], 0, "CAN_COLLIDE"];
_bridge setVectorDirAndUp [_direction, _up];
_bridge setPosWorld _middle;

// The point in the middle of the model has to end up there, not the centre of the object
private _error = _middle vectorDiff (_bridge modelToWorldWorld (_bridge selectionPosition ["middle", "Memory"]));
_bridge setPosWorld (getPosWorld _bridge vectorAdd _error);

_bridge setDamage (_vehicle getVariable [QGVAR(bridgeDamage), 0]);
[_vehicle, _bridge] call FUNC(copyPaint);

_bridge
