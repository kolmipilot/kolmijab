#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Registers the CBA settings of the bridge.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call kolmijab_bridge_fnc_initSettings
 *
 * Public: No
 */

[
    QGVAR(layTime), "SLIDER",
    [LLSTRING(LayTime), LLSTRING(LayTime_Tooltip)],
    [LELSTRING(Main,ModName), LLSTRING(DisplayName)],
    [10, 300, 60, 0], 1
] call CBA_fnc_addSetting;

[
    QGVAR(stowTime), "SLIDER",
    [LLSTRING(StowTime), LLSTRING(StowTime_Tooltip)],
    [LELSTRING(Main,ModName), LLSTRING(DisplayName)],
    [5, 300, 12, 0], 1
] call CBA_fnc_addSetting;
