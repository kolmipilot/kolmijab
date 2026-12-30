// Menu test. Run it before every release, with ACE and without: hemtt launch menu_test and hemtt launch menu_test_no_ace, then Play.
// It takes about 3 minutes. The player takes each seat and uses every function of the vehicle from its menu: the interaction menu
// of ACE, or the action menu of the game if ACE is not loaded. All cases have to pass

T_results = [];
T_ace = isClass (configFile >> "CfgPatches" >> "ace_interact_menu");

T_check = {
    params ["_name", "_passed"];
    T_results pushBack [_name, _passed];
    diag_log text format ["menu_test: %1 %2", ["FAILED", "passed"] select _passed, _name];
    systemChat format ["%1: %2", _name, ["FAILED", "passed"] select _passed];
};

// Entries of the action menu carry the name of the function as their argument
T_find = {
    params ["_object", "_function"];
    if (T_ace && {!isNull objectParent player}) exitWith {
        private _found = [];
        {
            private _action = _x # 0;
            if (_action # 0 isEqualTo ("kolmijab_bridge_" + _function)) then {_found = _action};
        } forEach (_object getVariable ["ace_interact_menu_selfActions", []]);
        _found
    };
    private _ids = (actionIDs _object) select {(_object actionParams _x) # 2 isEqualTo _function};
    if (_ids isEqualTo []) exitWith {[]};
    private _action = _object actionParams (_ids # 0);
    [_ids # 0, _action # 7, _action # 3]
};

T_can = {
    params ["_object", "_function"];
    private _action = [_object, _function] call T_find;
    if (_action isEqualTo []) exitWith {false};
    if (T_ace && {!isNull objectParent player}) exitWith {
        [_object, player, _action # 6] call (_action # 4)
    };
    private _target = _object;
    private _originalTarget = _object;
    player call compile (_action # 1)
};

// Without ACE, and on foot, this runs the action itself, as a click in the menu does
T_run = {
    params ["_object", "_function"];
    private _action = [_object, _function] call T_find;
    if (_action isEqualTo []) exitWith {diag_log text format ["menu_test: no action %1", _function]};
    if (T_ace && {!isNull objectParent player}) then {
        [{params ["_args", "_code"]; _args call _code}, [[_object, player, _action # 6], _action # 3]] call CBA_fnc_directCall;
    } else {
        player action ["User", _object, _action # 0];
    };
};

T_wait = {
    params ["_condition", "_time"];
    private _end = time + _time;
    waitUntil {sleep 0.1; time > _end || _condition};
    call _condition
};

// Path of the turret, [] is the driver
T_seat = {
    params ["_path"];
    waitUntil {
        moveOut player;
        sleep 0.3;
        if (_path isEqualTo []) then {player moveInDriver T_vehicle} else {player moveInTurret [T_vehicle, _path]};
        sleep 0.3;
        vehicle player isEqualTo T_vehicle
    };
};

T_finish = {
    private _failed = T_results select {!(_x # 1)};
    private _text = format ["menu_test: %1 of %2 passed, %3", count T_results - count _failed, count T_results, ["without ACE", "with ACE"] select T_ace];
    diag_log text _text;
    hint ([_text] + (_failed apply {"FAILED: " + _x # 0}) joinString "\n");
};

[] spawn {
    waitUntil {!isNull player && time > 1};
    T_vehicle = createVehicle ["kolmijab_jab", [2000, 2000, 0], [], 0, "CAN_COLLIDE"];
    T_vehicle setDir 0;
    player allowDamage false;
    sleep 2;

    kolmijab_bridge_layTime = 10;
    T_motion = {T_vehicle getVariable ["kolmijab_bridge_motion", ""]};
    T_loaded = {T_vehicle getVariable ["kolmijab_bridge_loaded", true]};
    private _key = ["kolmipilot's Joint Assault Bridge", "kolmijab_bridge_key"] call CBA_fnc_getKeybind;

    if (T_ace) then {
        ["no entries in the action menu with ACE", actionIDs T_vehicle isEqualTo []] call T_check;
    } else {
        ["laying and picking up stand at the end of the menu", ["lay", "pickUp"] findIf {(([T_vehicle, _x] call T_find) param [2, 0]) >= 0} == -1] call T_check;
    };
    ["on foot nothing can be done", ["lay", "pickUp", "stow"] findIf {[T_vehicle, _x] call T_can} == -1] call T_check;

    {
        _x params ["_seat", "_path"];
        [_path] call T_seat;
        [_seat + ": can lay the bridge and nothing else", [T_vehicle, "lay"] call T_can && !([T_vehicle, "pickUp"] call T_can) && !([T_vehicle, "stow"] call T_can)] call T_check;

        [T_vehicle, false] remoteExecCall ["engineOn", T_vehicle];
        sleep 1;
        [T_vehicle, "lay"] call T_run;
        sleep 1;
        [_seat + ": does not start with the engine off", call T_motion isEqualTo ""] call T_check;
        [T_vehicle, true] remoteExecCall ["engineOn", T_vehicle];
        [{isEngineOn T_vehicle}, 3] call T_wait;

        [T_vehicle, "lay"] call T_run;
        [_seat + ": starts laying", [{call T_motion isEqualTo "lay"}, 3] call T_wait] call T_check;
        sleep 1;
        [_seat + ": can only stop now", [T_vehicle, "stow"] call T_can && !([T_vehicle, "lay"] call T_can)] call T_check;
        [T_vehicle, "stow"] call T_run;
        [_seat + ": stops and stows", [{call T_motion isEqualTo "stow"}, 3] call T_wait && [{call T_motion isEqualTo ""}, 25] call T_wait && call T_loaded] call T_check;

        // Once from the menu, once with the key
        if (_path isEqualTo []) then {[T_vehicle, "lay"] call T_run} else {[] call (_key # 3)};
        [_seat + ": lays the bridge", [{!(call T_loaded)}, 25] call T_wait && {nearestObjects [T_vehicle, ["kolmijab_bridge"], 60] isNotEqualTo []}] call T_check;
        [{call T_motion isEqualTo ""}, 25] call T_wait;
        [_seat + ": can pick the bridge up", [T_vehicle, "pickUp"] call T_can && !([T_vehicle, "lay"] call T_can)] call T_check;
        if (_path isEqualTo []) then {[T_vehicle, "pickUp"] call T_run} else {[] call (_key # 3)};
        [_seat + ": picks the bridge up", [{call T_motion isEqualTo "" && call T_loaded}, 40] call T_wait && {nearestObjects [T_vehicle, ["kolmijab_bridge"], 60] isEqualTo []}] call T_check;
    } forEach [["driver", []], ["commander", [0]]];

    call T_finish;
};
