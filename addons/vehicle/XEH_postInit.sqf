#include "script_component.hpp"

if (hasInterface) then {
    ["vehicle", {
        params ["", "_vehicle"];
        [_vehicle] call FUNC(startScreen);
    }, true] call CBA_fnc_addPlayerEventHandler;
};
