#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Gives the bridge of one object the paint of the bridge of another one.
 *
 * Arguments:
 * 0: Object with the paint <OBJECT>
 * 1: Object to paint <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, cursorObject] call kolmijab_bridge_fnc_copyPaint
 *
 * Public: No
 */

params ["_from", "_to"];

private _find = {
    params ["_object"];
    getArray (configOf _object >> "hiddenSelections") find BRIDGE_SELECTION
};
private _fromIndex = [_from] call _find;
private _toIndex = [_to] call _find;
if (_fromIndex == -1 || {_toIndex == -1}) exitWith {};

private _texture = getObjectTextures _from param [_fromIndex, ""];
private _material = getObjectMaterials _from param [_fromIndex, ""];
if (_texture isNotEqualTo "") then {_to setObjectTextureGlobal [_toIndex, _texture]};
if (_material isNotEqualTo "") then {_to setObjectMaterialGlobal [_toIndex, _material]};
