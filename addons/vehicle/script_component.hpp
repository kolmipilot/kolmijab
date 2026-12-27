#define COMPONENT vehicle
#define COMPONENT_BEAUTIFIED Vehicle
#include "\z\kolmijab\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#include "\z\kolmijab\addons\main\script_macros.hpp"

#define MAX_HULL_DAMAGE 0.9 // From here on the vehicle is destroyed. ACE vehicle damage stops at 0.89
#define SCREEN_INTERVAL 0.2 // Seconds between two updates of the screens

#define IDC_SPEED 101
#define IDC_RPM 102
#define IDC_HEADING 103
#define IDC_FUEL 104
#define IDC_FUEL_BAR 105
#define IDC_ENGINE 106
#define IDC_TRACK_L 107
#define IDC_TRACK_R 108
#define IDC_BRIDGE 109
#define IDC_LAUNCHER 110
#define IDC_SLOPE 111
#define IDC_ROLL 112

#define BAR_WIDTH 0.9 // Of the full fuel bar, share of the screen width

#define COLOR_OK 0.55, 0.95, 0.65, 1
#define COLOR_WARN 1, 0.75, 0.25, 1
#define COLOR_BAD 1, 0.35, 0.3, 1
#define COLOR_LABEL 0.8, 0.85, 0.85, 1
