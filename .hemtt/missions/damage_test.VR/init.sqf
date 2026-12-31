// Damage test. Run it before every release, once with ACE and once without: hemtt launch damage_test, hemtt launch
// damage_test_no_ace, then Play. It takes about 1 minute
// Soldiers fire one rocket after another into one place of the vehicle, mines go off under it and a machine gun fires at it.
// The numbers below say after how many hits a part may break and the vehicle may be destroyed

T_class = "kolmijab_jab";
// Name, weapon, most hits until the part breaks, least and most hits until the vehicle is destroyed
T_weapons = [
    ["RPG-7", "launch_RPG7_F", 3, 4, 7],
    ["RPG-32", "launch_RPG32_F", 2, 1, 4],
    ["NLAW", "launch_NLAW_F", 2, 2, 3],
    ["Titan", "launch_B_Titan_short_F", 1, 1, 2]
];
// Name, from and to (right, front, height above the ground), parts that must take damage (one of them is enough where several
// stand together), reactive armour in the way
T_places = [
    ["front", [0.3, 35, 1.1], [0.3, 0, 1.1], ["HitHull"], false],
    ["right side", [35, 1, 1.25], [0, 1, 1.25], ["HitHull", "HitRTrack"], false],
    ["left side at the engine", [-35, -3, 1.25], [0, -3, 1.25], ["HitEngine", "HitHull", "HitLTrack"], false],
    ["rear", [0.2, -35, 1.1], [0.2, 0, 1.1], ["HitEngine"], false],
    ["launcher and bridge", [35, -1, 2.9], [0, -1, 2.9], ["HitLauncher"], false]
];
// Name, place, part that must take damage, least damage to it and to the hull
T_mines = [
    ["mine under the left track", [-1.5, 2.4, 0], "HitLTrack", 0.9, 0.2],
    ["mine under the right track", [1.5, -1, 0], "HitRTrack", 0.9, 0.2]
];
T_broken = 0.88;
T_results = [];

T_report = {
    params ["_passed", "_name", "_text"];
    _text = format ["%1 %2: %3", ["FAIL", "PASS"] select _passed, _name, _text];
    T_results pushBack _text;
    diag_log text ("DAMAGETEST " + _text);
};

T_percent = {
    params ["_vehicle"];
    getAllHitPointsDamage _vehicle params ["_names", "", "_damages"];
    private _list = [];
    {
        if (_x > 0.015 && {!("era" in toLower (_names # _forEachIndex))}) then {
            _list pushBack format ["%1 %2", _names # _forEachIndex select [3], round (100 * _x)];
        };
    } forEach _damages;
    _list joinString ", "
};

T_damage = {
    params ["_vehicle", "_parts"];
    if (_parts isEqualType "") then {_parts = [_parts]};
    selectMax (_parts apply {_vehicle getHitPointDamage _x})
};

T_spawn = {
    private _index = count T_all;
    private _position = [1500 + 90 * (_index % 8), 1500 + 100 * floor (_index / 8), 0.05];
    private _vehicle = createVehicle [T_class, _position, [], 0, "CAN_COLLIDE"];
    _vehicle setDir 0;
    _vehicle setPosATL _position;
    _vehicle allowCrewInImmobile true;
    private _group = createGroup [west, true];
    private _crew = ([[-1]] + allTurrets _vehicle) apply {
        private _unit = _group createUnit ["B_crew_F", [1400, 1400, 0], [], 0, "NONE"];
        _unit disableAI "ALL";
        if (_x isEqualTo [-1]) then {_unit moveInDriver _vehicle} else {_unit moveInTurret [_vehicle, _x]};
        _unit
    };
    _vehicle setVariable ["T_crew", _crew];
    T_all pushBack _vehicle;
    _vehicle
};

T_load = {
    params ["_soldier", "_launcher"];
    _soldier removeWeapon secondaryWeapon _soldier; // ACE leaves an empty tube of another class
    _soldier addWeapon _launcher;
    _soldier addWeaponItem [_launcher, compatibleMagazines _launcher # 0, true];
    if ("Titan" in _launcher) then {_soldier addWeaponItem [_launcher, "Titan_AT", true]};
    _soldier selectWeapon _launcher;
};

// A soldier with a launcher. The rocket is put on the line between two places of the vehicle when it leaves the tube
T_shooter = {
    params ["_vehicle", "_from", "_to", "_launcher"];
    // ACE has a tube of its own that is ready to fire
    if (_launcher == "launch_NLAW_F" && {isClass (configFile >> "CfgWeapons" >> "ACE_launch_NLAW_ready_F")}) then {
        _launcher = "ACE_launch_NLAW_ready_F";
    };
    private _soldier = (createGroup [east, true]) createUnit ["O_Soldier_F", _vehicle modelToWorld _from, [], 0, "CAN_COLLIDE"];
    _soldier allowDamage false;
    _soldier disableAI "ALL";
    _soldier setPosATL (getPosATL _vehicle vectorAdd [_from # 0, _from # 1, 0]);
    _soldier setDir (_soldier getDir _vehicle);
    removeAllWeapons _soldier;
    _soldier setVariable ["T_launcher", _launcher];
    [_soldier, _launcher] call T_load;
    _soldier switchMove "AmovPercMstpSrasWlnrDnon";
    private _origin = getPosASL _vehicle;
    _soldier setVariable ["T_line", [_origin vectorAdd _from, _origin vectorAdd _to]];
    _soldier addEventHandler ["Fired", {
        params ["_soldier", "", "", "", "", "", "_rocket"];
        _soldier getVariable "T_line" params ["_from", "_to"];
        private _dir = vectorNormalized (_to vectorDiff _from);
        private _speed = (vectorMagnitude velocity _rocket) max 100;
        _rocket setPosASL _from;
        _rocket setVectorDirAndUp [_dir, vectorNormalized (_dir vectorCrossProduct [_dir # 1, -(_dir # 0), 0.001])];
        _rocket setVelocity (_dir vectorMultiply _speed);
    }];
    _soldier
};

T_fire = {
    params ["_soldier"];
    private _weapon = currentWeapon _soldier;
    private _mode = getArray (configFile >> "CfgWeapons" >> _weapon >> "modes") # 0;
    _soldier forceWeaponFire [_weapon, [_mode, _weapon] select (_mode == "this")];
};

T_out = {
    params ["_unit"];
    !alive _unit || {lifeState _unit == "INCAPACITATED"} || {_unit getVariable ["ACE_isUnconscious", false]}
};

[] spawn {
    waitUntil {time > 1};
    player allowDamage false;
    player setPosATL [1400, 1450, 0];
    T_all = [];

    private _runs = [];
    {
        private _weapon = _x;
        {
            private _vehicle = call T_spawn;
            private _soldier = [_vehicle, _x # 1, _x # 2, _weapon # 1] call T_shooter;
            _runs pushBack [_vehicle, _soldier, _weapon, _x];
        } forEach T_places;
    } forEach T_weapons;
    private _mines = T_mines apply {[call T_spawn, _x]};
    private _twice = call T_spawn;
    private _pair = [0.8, 1.4] apply {[_twice, [35, _x, 1.25], [0, _x, 1.25], "launch_RPG7_F"] call T_shooter};
    private _gun = call T_spawn;
    sleep 3;

    for "_shot" from 1 to 8 do {
        {
            _x params ["_vehicle", "_soldier"];
            if (alive _vehicle) then {[_soldier] call T_fire};
        } forEach _runs;
        if (_shot == 1) then {
            {[_x] call T_fire} forEach _pair;
            {
                _x params ["_vehicle", "_case"];
                private _place = getPosATL _vehicle vectorAdd (_case # 1);
                _place set [2, 0];
                triggerAmmo createVehicle ["ATMine_Range_Ammo", _place, [], 0, "CAN_COLLIDE"];
            } forEach _mines;
            private _origin = getPosASL _gun;
            for "_i" from 0 to 39 do {
                private _bullet = createVehicle ["B_127x99_Ball", [0, 0, 1000], [], 0, "CAN_COLLIDE"];
                _bullet setPosASL (_origin vectorAdd [25, -3 + 0.1 * _i, 1.25]);
                _bullet setVectorDir [-1, 0, 0];
                _bullet setVelocity [-880, 0, 0];
            };
        };
        sleep 2.5;
        {
            _x params ["_vehicle", "_soldier", "_weapon", "_place"];
            private _states = _vehicle getVariable ["T_states", []];
            if (alive _vehicle || {!(_vehicle getVariable ["T_gone", false])}) then {
                _states pushBack ([_vehicle] call T_percent);
                private _worst = selectMax ((_place # 3) apply {[_vehicle, _x] call T_damage});
                if (_worst >= T_broken && {(_vehicle getVariable ["T_part", 0]) == 0}) then {_vehicle setVariable ["T_part", _shot]};
                if (_shot == 2) then {
                    _vehicle setVariable ["T_missed", (_place # 3) select {[_vehicle, _x] call T_damage < 0.1}];
                };
                _vehicle setVariable ["T_states", _states];
                if (!alive _vehicle) then {
                    _vehicle setVariable ["T_gone", true];
                    _vehicle setVariable ["T_end", _shot];
                };
            };
            [_soldier, _soldier getVariable "T_launcher"] call T_load;
        } forEach _runs;
        if (_shot == 1) then {
            {
                _x params ["_vehicle", "_case"];
                _case params ["_name", "", "_part", "_least", "_leastHull"];
                private _out = {[_x] call T_out} count (_vehicle getVariable "T_crew");
                private _hull = _vehicle getHitPointDamage "HitHull";
                private _passed = alive _vehicle && {_out == 0} && {_vehicle getHitPointDamage _part >= _least}
                    && {_hull >= _leastHull - 0.01} && {_hull <= 0.36} && {_vehicle getHitPointDamage "HitEngine" < 0.02};
                [_passed, _name, format ["crew out of action %1, damage in percent: %2", _out, [_vehicle] call T_percent]] call T_report;
            } forEach _mines;
            private _one = _runs # 1 # 0 getHitPointDamage "HitHull";
            private _both = _twice getHitPointDamage "HitHull";
            [abs (_both - 2 * _one) < 0.03, "two rockets at once", format ["hull %1, one rocket %2", _both toFixed 2, _one toFixed 2]] call T_report;
            [([_gun] call T_percent) == "", "40 rounds of 12.7 mm at the side", [_gun] call T_percent] call T_report;
        };
    };
    {
        _x params ["_vehicle", "", "_weapon", "_place"];
        _weapon params ["_name", "", "_mostPart", "_least", "_most"];
        _place params ["_where", "", "", "", "_tiles"];
        private _end = _vehicle getVariable ["T_end", 99];
        private _part = (_vehicle getVariable ["T_part", _end]) min _end;
        private _extra = [0, 2] select _tiles; // Each group of tiles stops one rocket, and two groups can cover the place
        private _missed = if (_end <= 2) then {[]} else {_vehicle getVariable ["T_missed", []]};
        private _passed = _part <= _mostPart + _extra + ([0, 1] select (_name == "Titan")) && {_end >= _least} && {_end <= _most + _extra}
            && {_missed isEqualTo [] || {_tiles}};
        [_passed, format ["%1, %2", _name, _where], format ["part broken after %1, vehicle destroyed after %2, no damage to %3, in percent: %4",
            _part, _end, _missed, (_vehicle getVariable ["T_states", []]) joinString " / "]] call T_report;
    } forEach _runs;

    private _failed = {_x select [0, 4] == "FAIL"} count T_results;
    diag_log text format ["DAMAGETEST DONE, %1 failed of %2", _failed, count T_results];
    hint format ["Damage test: %1 failed of %2\n\n%3", _failed, count T_results, (T_results select {_x select [0, 4] == "FAIL"}) joinString "\n"];
};
