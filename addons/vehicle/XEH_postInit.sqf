#include "script_component.hpp"

if (hasInterface) then {
    ["vehicle", {
        params ["", "_vehicle"];
        [_vehicle] call FUNC(startScreen);
    }, true] call CBA_fnc_addPlayerEventHandler;
};

if (isServer) then {
    [QGVAR(destroy), {
        params ["_vehicle", "_shooter", "_instigator"];
        _vehicle setDamage [1, true, _shooter, _instigator];
    }] call CBA_fnc_addEventHandler;
};

[QGVAR(hit), LINKFUNC(applyHit)] call CBA_fnc_addEventHandler;
[QGVAR(woundUnit), LINKFUNC(woundUnit)] call CBA_fnc_addEventHandler;

// The same damage with ACE vehicle damage, without it and without ACE
["kolmijab_jab", "init", {
    params ["_vehicle"];
    // ACE does not add its own event when it finds this. It leaves to chance what a hit breaks
    _vehicle setVariable ["ace_vehicle_damage_handleDamage", -1];
    _vehicle addEventHandler ["HandleDamage", {call FUNC(handleDamage)}];
    _vehicle addEventHandler ["HitPart", {call FUNC(handleHitPart)}];
}, true, [], true] call CBA_fnc_addClassEventHandler;
