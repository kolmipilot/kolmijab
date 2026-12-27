// The driver lies back under the front of the turret, as in the Abrams
class CfgMovesBasic {
    class DefaultDie;
    class ManActions {
        GVAR(driverIn) = QGVAR(driverIn);
        GVAR(driverOut) = QGVAR(driverOut);
    };
};

class CfgMovesMaleSdr: CfgMovesBasic {
    class States {
        class Crew;
        class GVAR(driverIn): Crew {
            file = QPATHTOF(data\anim\driver_in.rtm);
            interpolateTo[] = {QGVAR(driverKia), 1, QGVAR(driverOut), 1};
            leftHandIKCurve[] = {1};
            rightHandIKCurve[] = {1};
        };
        class GVAR(driverOut): GVAR(driverIn) {
            file = QPATHTOF(data\anim\driver_out.rtm);
            interpolateTo[] = {QGVAR(driverKia), 1, QGVAR(driverIn), 1};
        };
        class GVAR(driverKia): DefaultDie {
            actions = "DeadActions";
            file = QPATHTOF(data\anim\driver_kia.rtm);
            speed = 1; // Lasts one second
            looped = 0;
            terminal = 1;
            soundEnabled = 0;
            connectTo[] = {"Unconscious", 0.1};
        };
    };
};
