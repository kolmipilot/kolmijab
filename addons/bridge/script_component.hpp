#define COMPONENT bridge
#define COMPONENT_BEAUTIFIED Bridge
#include "\z\kolmijab\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#include "\z\kolmijab\addons\main\script_macros.hpp"

// What the launcher is doing, public variable of the vehicle. Empty when it rests on the hull
#define MOTION_LAY "lay"
#define MOTION_PICK_UP "pickUp"
#define MOTION_STOW "stow"

#define BRIDGE_LENGTH 19.2 // Metres, as modelled
#define BRIDGE_WIDTH 4.2
#define BRIDGE_SELECTION "camo_bridge" // Same name on the vehicle and on the laid bridge
#define TREAD_OFFSET 1.24 // From the middle line to the middle of a treadway

#define LAST_PRIORITY -10 // Below every other entry of the action menu, so that no single click starts the launcher
#define ANIMATION_PERIOD 60 // animPeriod of the launch source in the vehicle config
#define PITCH_PHASE 0.5 // Of the launch source, a little after the bridge stands upright
#define CHECK_INTERVAL 0.1 // Seconds

#define MAX_SPEED 1 // km/h
#define MAX_MOVE 1 // Metres the vehicle may move while the launcher works
#define MAX_DAMAGE 0.9 // Of the launcher, from here on it does not start
#define MAX_ROLL 8 // Degrees
#define MAX_STEP 0.6 // Metres between the ground under the near end and the plane of the vehicle
#define MAX_BUMP 0.35 // Metres the ground may stand out into the bridge
#define MIN_HEIGHT -0.5 // Metres ASL, the ends may lie in shallow water

#define SEARCH_DISTANCE 8 // Metres between the end of a laid bridge and the place where it can be picked up
#define MAX_OFFSET_SIDE 0.5
#define MAX_OFFSET_FORWARD 0.75
#define MAX_OFFSET_TURN 6 // Degrees
