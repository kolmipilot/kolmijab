#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Adds the bridge actions to a vehicle whose config has a bridge.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call kolmijab_bridge_fnc_addActions
 *
 * Public: No
 */

params ["_vehicle"];

if (!isText (configOf _vehicle >> QGVAR(object))) exitWith {};
if (!EGVAR(common,hasACE)) exitWith {[_vehicle] call FUNC(addMenuActions)};

{
    _x params ["_motion", "_name", "_condition"];
    private _action = [
        format [QGVAR(%1), _motion],
        _name,
        "",
        {
            params ["_target", "_player", "_motion"];
            [_target, _player, _motion] call FUNC(request);
        },
        _condition,
        {},
        _motion
    ] call ace_interact_menu_fnc_createAction;
    [_vehicle, 1, ["ACE_SelfActions"], _action] call ace_interact_menu_fnc_addActionToObject;
} forEach [
    [MOTION_LAY, LLSTRING(Lay), {params ["_target", "_player"]; [_target, _player] call FUNC(canLay)}],
    [MOTION_PICK_UP, LLSTRING(PickUp), {params ["_target", "_player"]; [_target, _player] call FUNC(canPickUp)}],
    [MOTION_STOW, LLSTRING(Cancel), {params ["_target", "_player"]; [_target, _player] call FUNC(canCancel)}]
];
