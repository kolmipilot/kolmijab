#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Adds the bridge actions to the action menu of the game, for use without ACE.
 * None of them can be set off without opening the menu first.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call kolmijab_bridge_fnc_addMenuActions
 *
 * Public: No
 */

params ["_vehicle"];

{
    _x params ["_motion", "_name", "_priority", "_condition"];
    _vehicle addAction [
        _name,
        {
            params ["_target", "_caller", "", "_motion"];
            [_target, _caller, _motion] call FUNC(request);
        },
        _motion,
        _priority,
        false,
        true,
        "",
        _condition
    ];
} forEach [
    [MOTION_LAY, LLSTRING(Lay), LAST_PRIORITY, QUOTE([ARR_2(_originalTarget,_this)] call FUNC(canLay))],
    [MOTION_PICK_UP, LLSTRING(PickUp), LAST_PRIORITY, QUOTE([ARR_2(_originalTarget,_this)] call FUNC(canPickUp))],
    [MOTION_STOW, LLSTRING(Cancel), 1.4, QUOTE([ARR_2(_originalTarget,_this)] call FUNC(canCancel))]
];
