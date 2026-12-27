// Contents of the screens inside the vehicle. The model shows them through ui textures, see hiddenSelectionsTextures.
// Coordinates and sizes are shares of the texture
class RscText;

class GVAR(ScreenText): RscText {
    x = 0.05;
    y = 0;
    w = 0.9;
    h = 0.09;
    font = "RobotoCondensedBold";
    sizeEx = 0.08;
    shadow = 0;
    colorText[] = {COLOR_LABEL};
    colorBackground[] = {0, 0, 0, 0};
};

class GVAR(ScreenValue): GVAR(ScreenText) {
    style = 1; // Right aligned
    colorText[] = {COLOR_OK};
};

class GVAR(ScreenBackground): GVAR(ScreenText) {
    x = 0;
    w = 1;
    h = 1;
    colorBackground[] = {0.01, 0.03, 0.035, 1};
};

#define SCREEN_ROW(NAME,IDC,TOP) \
    class NAME##Label: GVAR(ScreenText) { \
        y = TOP; \
        text = CSTRING(NAME); \
    }; \
    class NAME: GVAR(ScreenValue) { \
        idc = IDC; \
        y = TOP; \
    }

class GVAR(driverScreen) {
    idd = -1;
    onLoad = QUOTE(uiNamespace setVariable [ARR_2(QQGVAR(driverScreen),_this select 0)]);
    class ControlsBackground {
        class Background: GVAR(ScreenBackground) {};
    };
    class Controls {
        class Speed: GVAR(ScreenValue) {
            idc = IDC_SPEED;
            x = 0.03;
            y = 0.03;
            w = 0.36;
            h = 0.26;
            sizeEx = 0.26;
        };
        class SpeedUnit: GVAR(ScreenText) {
            x = 0.4;
            y = 0.17;
            w = 0.2;
            text = "km/h";
        };
        class Rpm: GVAR(ScreenValue) {
            idc = IDC_RPM;
            x = 0.55;
            y = 0.05;
            w = 0.25;
            h = 0.12;
            sizeEx = 0.11;
        };
        class RpmUnit: GVAR(ScreenText) {
            x = 0.81;
            y = 0.075;
            w = 0.18;
            text = CSTRING(Rpm);
        };
        class Heading: GVAR(ScreenValue) {
            idc = IDC_HEADING;
            x = 0.55;
            y = 0.17;
            w = 0.25;
            h = 0.12;
            sizeEx = 0.11;
        };
        class HeadingUnit: RpmUnit {
            y = 0.195;
            text = CSTRING(Heading);
        };
        SCREEN_ROW(Fuel,IDC_FUEL,0.32);
        class FuelBarBack: GVAR(ScreenText) {
            y = 0.41;
            h = 0.025;
            w = BAR_WIDTH;
            colorBackground[] = {0.15, 0.2, 0.2, 1};
        };
        class FuelBar: FuelBarBack {
            idc = IDC_FUEL_BAR;
            colorBackground[] = {COLOR_OK};
        };
        SCREEN_ROW(Engine,IDC_ENGINE,0.46);
        SCREEN_ROW(TrackLeft,IDC_TRACK_L,0.56);
        SCREEN_ROW(TrackRight,IDC_TRACK_R,0.66);
        SCREEN_ROW(Bridge,IDC_BRIDGE,0.76);
    };
};

class GVAR(commanderScreen) {
    idd = -1;
    onLoad = QUOTE(uiNamespace setVariable [ARR_2(QQGVAR(commanderScreen),_this select 0)]);
    class ControlsBackground {
        class Background: GVAR(ScreenBackground) {};
    };
    class Controls {
        SCREEN_ROW(Bridge,IDC_BRIDGE,0.06);
        SCREEN_ROW(Launcher,IDC_LAUNCHER,0.2);
        SCREEN_ROW(Slope,IDC_SLOPE,0.34);
        SCREEN_ROW(Roll,IDC_ROLL,0.48);
        SCREEN_ROW(Course,IDC_HEADING,0.62);
        SCREEN_ROW(Speed,IDC_SPEED,0.76);
    };
};
