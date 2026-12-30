#include "script_component.hpp"

if (isServer) then {
    [QGVAR(request), LINKFUNC(handleRequest)] call CBA_fnc_addEventHandler;
};

[QGVAR(notify), LINKFUNC(notify)] call CBA_fnc_addEventHandler;

// Raised where the vehicle is local
[QGVAR(holdVehicle), LINKFUNC(holdVehicle)] call CBA_fnc_addEventHandler;

// A new driver on another machine takes over the vehicle while the launcher works
["Tank", "Local", {
    params ["_vehicle", "_isLocal"];
    private _motion = _vehicle getVariable [QGVAR(motion), ""];
    private _isFree = _motion isEqualTo MOTION_STOW && {!(_vehicle getVariable [QGVAR(loaded), true])};
    if (_isLocal && _motion isNotEqualTo "" && {!_isFree}) then {
        [_vehicle, true] call FUNC(holdVehicle);
    };
}] call CBA_fnc_addClassEventHandler;

if (hasInterface) then {
    ["Tank", "init", {
        params ["_vehicle"];
        [_vehicle] call FUNC(addActions);
    }, true, [], true] call CBA_fnc_addClassEventHandler;

    // One key for everything: lays a loaded bridge, picks up the one in front, or brings the launcher back
    [
        [LELSTRING(Main,ModName), LLSTRING(DisplayName)],
        QGVAR(key),
        [LLSTRING(Key), LLSTRING(Key_Tooltip)],
        {
            private _unit = call CBA_fnc_currentUnit;
            private _vehicle = vehicle _unit;
            private _motion = switch (true) do {
                case ([_vehicle, _unit] call FUNC(canLay)): {MOTION_LAY};
                case ([_vehicle, _unit] call FUNC(canPickUp)): {MOTION_PICK_UP};
                case ([_vehicle, _unit] call FUNC(canCancel)): {MOTION_STOW};
                default {""};
            };
            if (_motion isEqualTo "") exitWith {false};
            [_vehicle, _unit, _motion] call FUNC(request);
            true
        },
        "",
        [0, [false, false, false]]
    ] call CBA_fnc_addKeybind;
};
