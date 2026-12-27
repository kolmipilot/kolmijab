#include "script_component.hpp"

if (isServer) then {
    [QGVAR(destroy), {
        params ["_vehicle", "_shooter"];
        _vehicle setDamage [1, true, _shooter, _shooter];
    }] call CBA_fnc_addEventHandler;
};

if (hasInterface) then {
    ["vehicle", {
        params ["", "_vehicle"];
        [_vehicle] call FUNC(startScreen);
    }, true] call CBA_fnc_addPlayerEventHandler;
};
