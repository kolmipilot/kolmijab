class CfgVehicles {
    class House_F;
    class kolmijab_bridge: House_F {
        author = AUTHOR;
        displayName = CSTRING(JABBridge);
        scope = 2;
        scopeCurator = 2;
        editorCategory = "EdCat_Structures";
        editorSubcategory = "EdSubcat_Default";
        model = QPATHTOF(data\kolmijab_bridge.p3d);
        icon = "iconObject_1x5";
        hiddenSelections[] = {"camo_bridge"};
        hiddenSelectionsTextures[] = {QPATHTOF(data\jab_bridge_co.paa)};
        hiddenSelectionsMaterials[] = {QPATHTOF(data\jab_bridge.rvmat)};
        armor = 3000;
        destrType = "DestructBuilding";
        cost = 100000;
    };
    class kolmijab_bridge_sand: kolmijab_bridge {
        author = AUTHOR;
        displayName = CSTRING(JABBridge_Sand);
        hiddenSelectionsTextures[] = {QPATHTOF(data\jab_bridge_sand_co.paa)};
        hiddenSelectionsMaterials[] = {QPATHTOF(data\jab_bridge_sand.rvmat)};
    };
};
