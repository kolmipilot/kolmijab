#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        author = AUTHOR;
        authors[] = {"kolmipilot"};
        url = ECSTRING(Main,Url);
        name = COMPONENT_NAME;
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "kolmijab_bridge",
            "A3_Anims_F_Config_Sdr",
            "A3_Armor_F",
            "A3_Sounds_F",
            "A3_Ui_F"
        };
        units[] = {"kolmijab_jab", "kolmijab_jab_sand"};
        weapons[] = {};
        VERSION_CONFIG;
    };
};

#include "CfgEventHandlers.hpp"
#include "CfgMoves.hpp"
#include "CfgVehicles.hpp"
#include "RscScreens.hpp"
