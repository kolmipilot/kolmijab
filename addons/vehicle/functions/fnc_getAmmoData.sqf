#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Tells what a type of ammunition does to armour, from its config. The answer is kept, as this runs for every hit.
 *
 * Arguments:
 * 0: Ammunition <STRING>
 *
 * Return Value:
 * 0: Kind: one of the AMMO_ values <NUMBER>
 * 1: Millimetres of steel it goes through for each m/s, or at all for a rocket with a shaped charge <NUMBER>
 * 2: Ammunition of the jet of a shaped charge, "" if there is none <STRING>
 *
 * Example:
 * ["R_PG7_F"] call kolmijab_vehicle_fnc_getAmmoData
 *
 * Public: No
 */

params ["_ammo"];

if (isNil QGVAR(ammoData)) then {
    GVAR(ammoData) = createHashMap;
};
private _data = GVAR(ammoData) get _ammo;
if (!isNil "_data") exitWith {_data};

private _config = configFile >> "CfgAmmo" >> _ammo;
private _simulation = toLowerANSI getText (_config >> "simulation");
private _hit = getNumber (_config >> "hit");
private _speed = getNumber (_config >> "typicalSpeed");
private _range = getNumber (_config >> "indirectHitRange");

private _jet = (_config >> "submunitionAmmo") call BIS_fnc_getCfgData;
if (isNil "_jet") then {_jet = ""};
if (_jet isEqualType []) then {_jet = _jet param [0, ""]};
// The NLAW of ACE only fires its charge downwards, when it flies over the target. A direct hit would do nothing at all
if (_jet isEqualTo "" && {isClass (configFile >> "CfgAmmo" >> (_ammo + "_Penetrator"))}) then {
    _jet = _ammo + "_Penetrator";
};
private _jetConfig = configFile >> "CfgAmmo" >> _jet;
private _jetSpeed = getNumber (_config >> "submunitionInitSpeed");
if (_jetSpeed <= 0) then {_jetSpeed = getNumber (_jetConfig >> "typicalSpeed")};
private _depth = [0, STEEL_PER_CALIBER * getNumber (_jetConfig >> "caliber") * _jetSpeed] select (_jet isNotEqualTo "");

_data = switch (true) do {
    case (_simulation isEqualTo "shotmine"): {
        [[AMMO_OTHER, AMMO_MINE] select (_hit >= MINE_MIN_HIT && _hit <= MINE_MAX_HIT && _range <= MINE_MAX_RANGE), 0, ""]
    };
    case (_depth >= SHAPED_MIN_DEPTH && _jetSpeed >= JET_MIN_SPEED): {
        [AMMO_SHAPED, _depth, _jet]
    };
    // The jet alone, from a missile that flies over the target. It slows down within metres, but its depth is meant for the start
    case (_speed >= JET_MIN_SPEED && {_ammo isKindOf ["ammo_Penetrator_Base", configFile >> "CfgAmmo"]}): {
        [AMMO_SHAPED, STEEL_PER_CALIBER * getNumber (_config >> "caliber") * _speed, ""]
    };
    case (getNumber (_config >> "explosive") >= 0.5 || {!(_simulation in ["shotbullet", "shotshell"])}): {
        [AMMO_OTHER, 0, ""]
    };
    // Fragments, and the slow jet that some mods give their mines
    case (_speed < JET_MIN_SPEED): {
        [AMMO_IGNORED, 0, ""]
    };
    default {
        [AMMO_KINETIC, STEEL_PER_CALIBER * getNumber (_config >> "caliber"), ""]
    };
};
GVAR(ammoData) set [_ammo, _data];
_data
