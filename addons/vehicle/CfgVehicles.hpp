class CfgVehicles {
    class LandVehicle;
    class Tank: LandVehicle {
        class NewTurret;
        class HitPoints;
    };
    class Tank_F: Tank {
        class HitPoints: HitPoints {
            class HitHull;
            class HitEngine;
            class HitFuel;
            class HitLTrack;
            class HitRTrack;
        };
    };

    class kolmijab_jab: Tank_F {
        author = AUTHOR;
        displayName = CSTRING(JAB);
        scope = 2;
        scopeCurator = 2;
        side = 1;
        faction = "BLU_F";
        crew = "B_crew_F";
        typicalCargo[] = {"B_crew_F"};
        vehicleClass = "Armored";
        editorSubcategory = "EdSubcat_Tanks";
        model = QPATHTOF(data\kolmijab_jab.p3d);
        editorPreview = QPATHTOF(data\preview_jab.jpg);
        hiddenSelections[] = {"screen_dash", "screen_status", "camo_hull_1", "camo_hull_2", "camo_hull_3", "camo_hull_4", "camo_gear", "camo_launcher", "camo_bridge"};
        hiddenSelectionsTextures[] = {
            "#(rgb,1024,1024,1)ui('kolmijab_vehicle_driverScreen','kolmijab_vehicle_driverScreen','ca')",
            "#(rgb,1024,1024,1)ui('kolmijab_vehicle_commanderScreen','kolmijab_vehicle_commanderScreen','ca')",
            QPATHTOF(data\jab_hull_1_co.paa), QPATHTOF(data\jab_hull_2_co.paa),
            QPATHTOF(data\jab_hull_3_co.paa), QPATHTOF(data\jab_hull_4_co.paa),
            QPATHTOF(data\jab_gear_co.paa), QPATHTOF(data\jab_launcher_co.paa),
            QPATHTOEF(bridge,data\jab_bridge_co.paa)
        };
        class TextureSources {
            class Woodland {
                displayName = CSTRING(Woodland);
                author = AUTHOR;
                textures[] = {
                    "#(rgb,1024,1024,1)ui('kolmijab_vehicle_driverScreen','kolmijab_vehicle_driverScreen','ca')",
                    "#(rgb,1024,1024,1)ui('kolmijab_vehicle_commanderScreen','kolmijab_vehicle_commanderScreen','ca')",
                    QPATHTOF(data\jab_hull_1_co.paa), QPATHTOF(data\jab_hull_2_co.paa),
                    QPATHTOF(data\jab_hull_3_co.paa), QPATHTOF(data\jab_hull_4_co.paa),
                    QPATHTOF(data\jab_gear_co.paa), QPATHTOF(data\jab_launcher_co.paa),
                    QPATHTOEF(bridge,data\jab_bridge_co.paa)
                };
                materials[] = {
                    "", "", // The screens keep their own
                    QPATHTOF(data\jab_hull_1.rvmat), QPATHTOF(data\jab_hull_2.rvmat),
                    QPATHTOF(data\jab_hull_3.rvmat), QPATHTOF(data\jab_hull_4.rvmat),
                    QPATHTOF(data\jab_gear.rvmat), QPATHTOF(data\jab_launcher.rvmat),
                    QPATHTOEF(bridge,data\jab_bridge.rvmat)
                };
                factions[] = {};
            };
            class Sand: Woodland {
                displayName = CSTRING(Sand);
                textures[] = {
                    "#(rgb,1024,1024,1)ui('kolmijab_vehicle_driverScreen','kolmijab_vehicle_driverScreen','ca')",
                    "#(rgb,1024,1024,1)ui('kolmijab_vehicle_commanderScreen','kolmijab_vehicle_commanderScreen','ca')",
                    QPATHTOF(data\jab_hull_1_sand_co.paa), QPATHTOF(data\jab_hull_2_sand_co.paa),
                    QPATHTOF(data\jab_hull_3_sand_co.paa), QPATHTOF(data\jab_hull_4_sand_co.paa),
                    QPATHTOF(data\jab_gear_sand_co.paa), QPATHTOF(data\jab_launcher_sand_co.paa),
                    QPATHTOEF(bridge,data\jab_bridge_sand_co.paa)
                };
                materials[] = {
                    "", "", // The screens keep their own
                    QPATHTOF(data\jab_hull_1_sand.rvmat), QPATHTOF(data\jab_hull_2_sand.rvmat),
                    QPATHTOF(data\jab_hull_3_sand.rvmat), QPATHTOF(data\jab_hull_4_sand.rvmat),
                    QPATHTOF(data\jab_gear_sand.rvmat), QPATHTOF(data\jab_launcher_sand.rvmat),
                    QPATHTOEF(bridge,data\jab_bridge_sand.rvmat)
                };
            };
        };
        textureList[] = {"Woodland", 1};
        GVAR(hasScreens) = 1;
        reversed = 0; // The model is built facing +Z; the engine default turns it around

        // Crew. Turned in, both seats look at the interior in the crew view LODs; turned out, at the outer LODs
        hasDriver = 1;
        hideProxyInCombat = 1;
        forceHideDriver = 0;
        canHideDriver = -1;
        driverAction = QGVAR(driverOut); // Keeps the hands inside the hatch ring
        driverInAction = QGVAR(driverIn);
        driverLeftHandAnimName = "";
        driverRightHandAnimName = "";
        driverForceOptics = 0;
        viewDriverInExternal = 0;
        LODDriverTurnedIn = 1100;
        LODDriverTurnedOut = 0;
        LODDriverOpticsIn = 0;
        animationSourceHatch = "hatchDriver";
        driverCompartments = "Compartment1";
        getInAction = "GetInLow";
        getOutAction = "GetOutLow";
        memoryPointDriverOptics = "driverview";
        driverOpticsModel = "\A3\weapons_f\reticle\Optics_Driver_01_F";
        memoryPointsGetInDriver = "pos driver";
        memoryPointsGetInDriverDir = "pos driver dir";
        transportSoldier = 0;
        getInRadius = 4;
        // ACE get-in points at the hatches instead of at the seats. Must repeat the model path exactly
        ace_quickmount_seatPositions[] = {QPATHTOF(data\kolmijab_jab.p3d), {
            {{}, "_target selectionPosition ['hatch_driver', 'Memory']"},
            {{-1}, "_target selectionPosition ['hatch_driver', 'Memory']"},
            {{0}, "_target selectionPosition ['hatch_commander', 'Memory']"}
        }};

        // Protection
        armor = 600;
        armorStructural = 4;
        damageResistance = 0.02;
        crewVulnerable = 0;
        crewExplosionProtection = 0.9999; // As in the tanks of the game. Tank_F has 0.9995, with which a mine kills the crew

        // Steel in millimetres: front, side, rear, top. What is left of a hit behind the plate does the damage, see fnc_applyHit
        GVAR(plates)[] = {420, 100, 90, 40};
        GVAR(zones)[] = {{"jab_", "HitLauncher", {100, 100, 90, 40}}}; // Component of the fire geometry, hit point, plates
        GVAR(engineEnd) = -1.6; // The engine compartment reaches from the rear to here
        GVAR(trackTop) = -1.17;
        ace_cookoff_cookoffSelections[] = {"hatch_commander", "hatch_driver"};

        // Driving
        simulation = "tankX";
        maxSpeed = 65;
        enginePower = 1119; // 1500 hp gas turbine
        peakTorque = 5300;
        idleRpm = 900;
        redRpm = 3000;
        maxOmega = 314.16; // redRpm in rad/s
        minOmega = 94.25; // idleRpm in rad/s
        torqueCurve[] = {{0, 0.6}, {0.3, 0.9}, {0.5, 1}, {0.7, 0.9}, {0.9, 0.7}, {1, 0.4}};
        engineMOI = 6;
        clutchStrength = 180;
        thrustDelay = 0.2;
        brakeIdleSpeed = 1.78;
        dampingRateFullThrottle = 0.3;
        dampingRateZeroThrottleClutchEngaged = 5;
        dampingRateZeroThrottleClutchDisengaged = 0.5;
        tankTurnForce = 900000; // 55 degrees per second on the spot. With more, the AI strays from the middle of the bridge
        latency = 0.1;
        engineLosses = 25;
        transmissionLosses = 15;
        fuelCapacity = 82.5; // Same as the Slammer in game; not litres
        ace_refuel_fuelCapacity = 1900; // Litres
        waterLeakiness = 10;
        maxFordingDepth = 1.2;
        class complexGearbox {
            GearboxRatios[] = {"R2", -2.0, "R1", -4.4, "N", 0, "D1", 4.4, "D2", 2.6, "D3", 1.5, "D4", 0.7};
            TransmissionRatios[] = {"High", 10};
            gearBoxMode = "auto";
            moveOffGear = 1;
            driveString = "D";
            neutralString = "N";
            reverseString = "R";
            gearUpMaxCoef = 0.95;
            gearDownMaxCoef = 0.85;
            gearUpMinCoef = 0.65;
            gearDownMinCoef = 0.55;
            transmissionDelay = 0.1;
        };
        numberPhysicalWheels = 14; // Tank_F assumes 16
        wheelCircumference = 2.38; // 2 * pi * 0.379 m
        class Wheels {
            class Left1 {
                boneName = "damper_l1"; // Damper bone, not the visual wheel bone
                center = "wheel_1_1_axis";
                boundary = "wheel_1_1_bound";
                side = "left";
                steering = 0;
                suspForceAppPointOffset = "wheel_1_1_axis";
                tireForceAppPointOffset = "wheel_1_1_axis";
                suspTravelDirection[] = {0, -1, 0};
                width = 0.65;
                mass = 150;
                MOI = 50;
                dampingRate = 0.1;
                dampingRateInAir = 8000;
                maxBrakeTorque = 20000;
                maxHandBrakeTorque = 40000;
                maxCompression = 0.15; // Keep equal to offset1 in model.cfg
                maxDroop = 0.15; // Keep equal to -offset0 in model.cfg
                sprungMass = 4664; // 65300 kg / 14 wheels
                springStrength = 305000; // sprungMass * 9.81 / maxDroop
                springDamperRate = 52000; // About 0.7 of critical damping
                longitudinalStiffnessPerUnitGravity = 100000;
                latStiffX = 25;
                latStiffY = 280;
                frictionVsSlipGraph[] = {{0, 1}, {0.5, 1}, {1, 1}};
            };
            class Left2: Left1 {
                boneName = "damper_l2";
                center = "wheel_1_2_axis";
                boundary = "wheel_1_2_bound";
                suspForceAppPointOffset = "wheel_1_2_axis";
                tireForceAppPointOffset = "wheel_1_2_axis";
            };
            class Left3: Left1 {
                boneName = "damper_l3";
                center = "wheel_1_3_axis";
                boundary = "wheel_1_3_bound";
                suspForceAppPointOffset = "wheel_1_3_axis";
                tireForceAppPointOffset = "wheel_1_3_axis";
            };
            class Left4: Left1 {
                boneName = "damper_l4";
                center = "wheel_1_4_axis";
                boundary = "wheel_1_4_bound";
                suspForceAppPointOffset = "wheel_1_4_axis";
                tireForceAppPointOffset = "wheel_1_4_axis";
            };
            class Left5: Left1 {
                boneName = "damper_l5";
                center = "wheel_1_5_axis";
                boundary = "wheel_1_5_bound";
                suspForceAppPointOffset = "wheel_1_5_axis";
                tireForceAppPointOffset = "wheel_1_5_axis";
            };
            class Left6: Left1 {
                boneName = "damper_l6";
                center = "wheel_1_6_axis";
                boundary = "wheel_1_6_bound";
                suspForceAppPointOffset = "wheel_1_6_axis";
                tireForceAppPointOffset = "wheel_1_6_axis";
            };
            class Left7: Left1 {
                boneName = "damper_l7";
                center = "wheel_1_7_axis";
                boundary = "wheel_1_7_bound";
                suspForceAppPointOffset = "wheel_1_7_axis";
                tireForceAppPointOffset = "wheel_1_7_axis";
            };
            class Right1: Left1 {
                boneName = "damper_r1";
                center = "wheel_2_1_axis";
                boundary = "wheel_2_1_bound";
                suspForceAppPointOffset = "wheel_2_1_axis";
                tireForceAppPointOffset = "wheel_2_1_axis";
                side = "right";
            };
            class Right2: Left1 {
                boneName = "damper_r2";
                center = "wheel_2_2_axis";
                boundary = "wheel_2_2_bound";
                suspForceAppPointOffset = "wheel_2_2_axis";
                tireForceAppPointOffset = "wheel_2_2_axis";
                side = "right";
            };
            class Right3: Left1 {
                boneName = "damper_r3";
                center = "wheel_2_3_axis";
                boundary = "wheel_2_3_bound";
                suspForceAppPointOffset = "wheel_2_3_axis";
                tireForceAppPointOffset = "wheel_2_3_axis";
                side = "right";
            };
            class Right4: Left1 {
                boneName = "damper_r4";
                center = "wheel_2_4_axis";
                boundary = "wheel_2_4_bound";
                suspForceAppPointOffset = "wheel_2_4_axis";
                tireForceAppPointOffset = "wheel_2_4_axis";
                side = "right";
            };
            class Right5: Left1 {
                boneName = "damper_r5";
                center = "wheel_2_5_axis";
                boundary = "wheel_2_5_bound";
                suspForceAppPointOffset = "wheel_2_5_axis";
                tireForceAppPointOffset = "wheel_2_5_axis";
                side = "right";
            };
            class Right6: Left1 {
                boneName = "damper_r6";
                center = "wheel_2_6_axis";
                boundary = "wheel_2_6_bound";
                suspForceAppPointOffset = "wheel_2_6_axis";
                tireForceAppPointOffset = "wheel_2_6_axis";
                side = "right";
            };
            class Right7: Left1 {
                boneName = "damper_r7";
                center = "wheel_2_7_axis";
                boundary = "wheel_2_7_bound";
                suspForceAppPointOffset = "wheel_2_7_axis";
                tireForceAppPointOffset = "wheel_2_7_axis";
                side = "right";
            };
        };

        // Effects
        // The track textures move with the vehicle. One texture repeat is 6 shoes, 1.164 m
        selectionLeftOffset = "PasOffsetL";
        selectionRightOffset = "PasOffsetP";
        tracksSpeed = 2.04; // Measured in game: 1 moves the texture at 0.49 of the ground speed

        memoryPointTrack1L = "track_ll";
        memoryPointTrack1R = "track_lr";
        memoryPointTrack2L = "track_rl";
        memoryPointTrack2R = "track_rr";
        memoryPointSupply = "supply";
        class Exhausts {
            class Exhaust1 {
                position = "exhaust";
                direction = "exhaust_dir";
                effect = "ExhaustEffectTankBack";
            };
        };

        // Vanilla Slammer sounds, from A3_Sounds_F
        soundGetIn[] = {"A3\Sounds_F_EPB\Tracked\noises\get_in_out.wss", 0.56234133, 1};
        soundGetOut[] = {"A3\Sounds_F_EPB\Tracked\noises\get_in_out.wss", 0.56234133, 1, 20};
        soundEngineOnInt[] = {"A3\Sounds_F\vehicles2\armor\MBT_01\MBT_01_Engine_Int_Start.wss", 0.56234133, 1};
        soundEngineOffInt[] = {"A3\Sounds_F\vehicles2\armor\MBT_01\MBT_01_Engine_Int_Stop.wss", 0.56234133, 1};
        soundEngineOnExt[] = {"A3\Sounds_F\vehicles2\armor\MBT_01\MBT_01_Engine_Ext_Start.wss", 6.3095737, 1, 100};
        soundEngineOffExt[] = {"A3\Sounds_F\vehicles2\armor\MBT_01\MBT_01_Engine_Ext_Stop.wss", 6.3095737, 1, 100};
        class Sounds {
            soundSetsInt[] = {
                "MBT_01_Engine_RPM0_INT_SoundSet",
                "MBT_01_Engine_RPM1_INT_SoundSet",
                "MBT_01_Engine_RPM2_INT_SoundSet",
                "MBT_01_Engine_RPM3_INT_SoundSet",
                "MBT_01_Engine_RPM4_INT_SoundSet",
                "MBT_01_Engine_RPM5_INT_SoundSet",
                "MBT_01_Engine_RPM6_INT_SoundSet",
                "MBT_01_Engine_INT_Burst_SoundSet",
                "MBT_01_Tracks_01_INT_SoundSet",
                "MBT_01_Tracks_02_INT_SoundSet",
                "MBT_01_Tracks_03_INT_SoundSet",
                "MBT_01_Tracks_04_INT_SoundSet",
                "MBT_01_Tracks_05_INT_SoundSet",
                "MBT_01_Tracks_06_INT_SoundSet",
                "MBT_01_Interior_Tone_Engine_Off_SoundSet",
                "MBT_01_Interior_Tone_Engine_On_SoundSet",
                "MBT_01_Rattling_INT_SoundSet",
                "MBT_01_Rain_INT_SoundSet",
                "MBT_01_Tracks_Brake_Hard_INT_SoundSet",
                "MBT_01_Tracks_Brake_Soft_INT_SoundSet",
                "MBT_01_Tracks_Turn_Hard_INT_SoundSet",
                "MBT_01_Tracks_Turn_Soft_INT_SoundSet",
                "MBT_01_Drive_Water_INT_SoundSet",
                "MBT_01_Drive_Dirt_INT_SoundSet",
                "Tracks_Movement_Dirt_Int_01_SoundSet",
                "Tracks_Surface_Soft_Int_SoundSet",
                "Tracks_Surface_Sand_Int_SoundSet",
                "Tracks_Surface_Squeaks_Soft_Int_SoundSet",
                "Tracks_Surface_Squeaks_Hard_Int_SoundSet",
                "Tanks_Material_Strain_Int_SoundSet",
                "Tank_General_Collision_Int_SoundSet"
            };
            soundSetsExt[] = {
                "MBT_01_Engine_RPM0_EXT_SoundSet",
                "MBT_01_Engine_RPM1_EXT_SoundSet",
                "MBT_01_Engine_RPM2_EXT_SoundSet",
                "MBT_01_Engine_RPM3_EXT_SoundSet",
                "MBT_01_Engine_RPM4_EXT_SoundSet",
                "MBT_01_Engine_RPM5_EXT_SoundSet",
                "MBT_01_Engine_RPM6_EXT_SoundSet",
                "MBT_01_Engine_EXT_Burst_SoundSet",
                "MBT_01_Tracks_01_EXT_SoundSet",
                "MBT_01_Tracks_02_EXT_SoundSet",
                "MBT_01_Tracks_03_EXT_SoundSet",
                "MBT_01_Tracks_04_EXT_SoundSet",
                "MBT_01_Tracks_05_EXT_SoundSet",
                "MBT_01_Tracks_06_EXT_SoundSet",
                "MBT_01_Rain_EXT_SoundSet",
                "MBT_01_Tracks_Brake_Hard_EXT_SoundSet",
                "MBT_01_Tracks_Brake_Soft_EXT_SoundSet",
                "MBT_01_Tracks_Turn_Hard_EXT_SoundSet",
                "MBT_01_Tracks_Turn_Soft_EXT_SoundSet",
                "MBT_01_Drive_Water_EXT_SoundSet",
                "MBT_01_Drive_Dirt_EXT_SoundSet",
                "Tracks_Movement_Dirt_Ext_01_SoundSet",
                "Tracks_Surface_Soft_Ext_SoundSet",
                "Tracks_Surface_Sand_Ext_SoundSet",
                "Tracks_Surface_Squeaks_Soft_Ext_SoundSet",
                "Tracks_Surface_Squeaks_Hard_Ext_SoundSet",
                "Tank_General_Collision_SoundShader"
            };
        };

        class HitPoints: HitPoints {
            class HitHull: HitHull {
                name = "hit_hull";
                visual = "-";
                armor = 1.15;
                radius = 0.4;
                passThrough = 1;
                explosionShielding = 0.2;
                minimalHit = 0.18; // Keeps 30 mm rounds from wearing it down
            };
            class HitEngine: HitEngine {
                name = "hit_engine";
                visual = "-";
                armor = 0.65;
                radius = 0.35;
                passThrough = 1;
                explosionShielding = 0.2;
                minimalHit = 0.24;
            };
            class HitFuel: HitFuel {
                name = "hit_fuel";
                visual = "-";
            };
            class HitLTrack: HitLTrack {
                name = "hit_ltrack";
                visual = "-";
                armor = 0.6;
                radius = 0.4;
                passThrough = 0;
                explosionShielding = 1.4;
                minimalHit = 0.08;
            };
            class HitRTrack: HitRTrack {
                name = "hit_rtrack";
                visual = "-";
                armor = 0.6;
                radius = 0.4;
                passThrough = 0;
                explosionShielding = 1.4;
                minimalHit = 0.08;
            };
            class HitLauncher { // From 0.9 on the bridge addon does not start the launcher any more
                name = "hit_launcher";
                material = -1;
                visual = "-";
                armor = 0.35;
                radius = 0.4;
                passThrough = 0;
                explosionShielding = 1;
                minimalHit = 0.1;
            };
        };

        class Turrets {
            // The commander has no weapon and works with the camera on the right arm
            class CommanderTurret: NewTurret {
                gunnerName = CSTRING(Commander);
                body = "commander_turret";
                gun = "commander_gun";
                animationSourceBody = "commander_turret";
                animationSourceGun = "commander_gun";
                animationSourceHatch = "hatchCommander";
                proxyType = "CPCommander";
                proxyIndex = 1;
                primaryGunner = 0;
                primaryObserver = 1;
                commanding = 2;
                weapons[] = {};
                magazines[] = {};
                soundServo[] = {"A3\Sounds_F\vehicles\armor\noises\servo_armor_comm.wss", 0.56234133, 1, 30};
                soundServoVertical[] = {"A3\Sounds_F\vehicles\armor\noises\servo_armor_comm.wss", 0.56234133, 1, 30};
                minElev = -30;
                maxElev = 60;
                initElev = 0;
                maxHorizontalRotSpeed = 1.5;
                maxVerticalRotSpeed = 1.5;
                minTurn = -360;
                maxTurn = 360;
                initTurn = 0;
                stabilizedInAxes = 3;
                memoryPointsGetInGunner = "pos commander";
                memoryPointsGetInGunnerDir = "pos commander dir";
                memoryPointGunnerOptics = "commanderview";
                gunBeg = "hatch_commander"; // ACE lets smoke out here when the vehicle burns
                gunnerOpticsModel = "\A3\weapons_f\reticle\Optics_Commander_02_F";
                gunnerForceOptics = 0; // Sees his compartment first, the camera is the sight
                forceHideGunner = 0;
                canHideGunner = -1; // With 0 the game treats him as always turned out
                viewGunnerInExternal = 0;
                gunnerAction = "commander_mbt3_out"; // Only the head and shoulders are out, there is a cross beam 0.46 m over the hatch
                gunnerInAction = "Commander_MBT_01_cannon_F_in";
                gunnerGetInAction = "GetInLow";
                gunnerGetOutAction = "GetOutLow";
                gunnerCompartments = "Compartment1";
                LODTurnedIn = 1000;
                LODTurnedOut = 0;
                LODOpticsIn = 0;
                turretInfoType = "RscOptics_MBT_01_commander";
                class HitPoints {};
                class ViewGunner { // The windows of the cupola and the screens below them in one view
                    initAngleX = -14;
                    minAngleX = -65;
                    maxAngleX = 85;
                    initAngleY = 0;
                    minAngleY = -150;
                    maxAngleY = 150;
                    initFov = 0.95;
                    minFov = 0.25;
                    maxFov = 1.25;
                };
                class ViewOptics {
                    initAngleX = 0;
                    minAngleX = -30;
                    maxAngleX = 30;
                    initAngleY = 0;
                    minAngleY = -100;
                    maxAngleY = 100;
                    initFov = 0.7;
                    minFov = 0.1;
                    maxFov = 0.9;
                    visionMode[] = {"Normal", "NVG"};
                };
            };
        };

        // Screens inside: the driver sees the view ahead, the commander the picture of the camera
        class RenderTargets {
            class driver_display {
                renderTarget = "kolmijab_driver_pip"; // Same name as in the model texture
                BBoxes[] = {"pip_drv_tl", "pip_drv_tr", "pip_drv_bl", "pip_drv_br"};
                class CameraView1 {
                    pointPosition = "driverview";
                    pointDirection = "driverview_dir";
                    renderVisionMode = 0;
                    renderQuality = 2;
                    fov = 0.8;
                    turret[] = {-1};
                };
            };
            class commander_display {
                renderTarget = "kolmijab_commander_pip";
                BBoxes[] = {"pip_com_tl", "pip_com_tr", "pip_com_bl", "pip_com_br"};
                class CameraView1 {
                    pointPosition = "commanderview";
                    pointDirection = "commanderview_dir";
                    renderVisionMode = 0;
                    renderQuality = 2;
                    fov = 0.7;
                    turret[] = {0};
                };
            };
        };

        smokeLauncherGrenadeCount = 0;

        // Bridge, read by the bridge addon
        EGVAR(bridge,object) = "kolmijab_bridge"; // Takes the place of the bridge on the vehicle once it is laid
        EGVAR(bridge,launch) = "bridge_launch"; // Animation sources
        EGVAR(bridge,gone) = "bridge_gone";
        EGVAR(bridge,pitch) = "bridge_pitch";
        EGVAR(bridge,hitPoint) = "HitLauncher";
        EGVAR(bridge,near) = "bridge_near"; // Memory point under the near end of the laid bridge
        EGVAR(bridge,length) = 20.7; // From there to the far end
        EGVAR(bridge,maxPitch) = 12; // Degrees at 1 of the pitch source, see data\model.cfg

        class AnimationSources {
            class HitLTrack_src { // Takes a destroyed track off its wheels in data\model.cfg
                source = "Hit";
                hitpoint = "HitLTrack";
                raw = 1;
            };
            class HitRTrack_src: HitLTrack_src {
                hitpoint = "HitRTrack";
            };
            class bridge_launch {
                source = "user";
                animPeriod = 60; // The bridge addon sets the pace, see ANIMATION_PERIOD there
                initPhase = 0;
                sound = "ServoRampSound_2";
                soundPosition = "jab_arm_axis";
            };
            class bridge_pitch {
                source = "user";
                animPeriod = 15;
                initPhase = 0;
            };
            class bridge_gone {
                source = "user";
                animPeriod = 0.001;
                initPhase = 0;
            };
        };
    };

    class kolmijab_jab_sand: kolmijab_jab {
        author = AUTHOR;
        displayName = CSTRING(JAB_Sand);
        editorPreview = QPATHTOF(data\preview_jab_sand.jpg);
        hiddenSelectionsTextures[] = {
            "#(rgb,1024,1024,1)ui('kolmijab_vehicle_driverScreen','kolmijab_vehicle_driverScreen','ca')",
            "#(rgb,1024,1024,1)ui('kolmijab_vehicle_commanderScreen','kolmijab_vehicle_commanderScreen','ca')",
            QPATHTOF(data\jab_hull_1_sand_co.paa), QPATHTOF(data\jab_hull_2_sand_co.paa),
            QPATHTOF(data\jab_hull_3_sand_co.paa), QPATHTOF(data\jab_hull_4_sand_co.paa),
            QPATHTOF(data\jab_gear_sand_co.paa), QPATHTOF(data\jab_launcher_sand_co.paa),
            QPATHTOEF(bridge,data\jab_bridge_sand_co.paa)
        };
        hiddenSelectionsMaterials[] = {
            "", "", // The screens keep their own
            QPATHTOF(data\jab_hull_1_sand.rvmat), QPATHTOF(data\jab_hull_2_sand.rvmat),
            QPATHTOF(data\jab_hull_3_sand.rvmat), QPATHTOF(data\jab_hull_4_sand.rvmat),
            QPATHTOF(data\jab_gear_sand.rvmat), QPATHTOF(data\jab_launcher_sand.rvmat),
            QPATHTOEF(bridge,data\jab_bridge_sand.rvmat)
        };
        textureList[] = {"Sand", 1};
    };
};
