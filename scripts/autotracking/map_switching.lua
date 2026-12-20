CURRENT_REGION = nil
CURRENT_CAMPAIGN = nil

SPAWN_NAMING =
{
    ["Chimney_Canopy"] = "Chimney Canopy",
    ["Drainage_System"] = "Drainage System",
    ["Garbage_Wastes"] = "Garbage Wastes",
    ["Industrial_Complex"] = "Industrial Complex",
    ["Farm_Arrays"] = "Farm Arrays",
    ["Depth"] = "Subterranean",
    ["Filtration_System"] = "Subterranean",
    ["Filtration_System_DS"] = "Subterranean",
    ["Subway"] = "Subterranean",
    ["Chasm"] = "Subterranean",
    ["Shaded_Citadel_GW"] = "Shaded Citadel",
    ["Shaded_Citadel_UW"] = "Shaded Citadel",
    ["Shaded_Citadel_SL"] = "Shaded Citadel",
    ["Shaded_Citadel_HI"] = "Shaded Citadel",
    ["Shaded_Citadel_Dark"] = "Shaded Citadel",
    ["Outskirts_Center"] = "Outskirts",
    ["Roots"] = "Outskirts",
    ["Spawn"] = "Outskirts",
    ["Above_Spawn"] = "Outskirts",
    ["The_Precipice"] = "Shoreline",
    ["Shore"] = "Shoreline",
    ["Submerged"] = "Shoreline",
    ["Above_Moon"] = "Shoreline",
    ["Access_Tunnel"] = "Five Pebbles",
    ["Memory_Conflux"] = "Five Pebbles",
    ["Puppet"] = "Five Pebbles",
    ["Sky_Islands"] = "Sky Islands",
    ["The_Leg"] = "The Exterior",
    ["The_Wall"] = "The Exterior",
    ["Underhang"] = "The Exterior",
    ["Shaded_Citadel_Saint"] = "Silent Construct",
    ["Looks_to_the_Moon"] = "Looks to the Moon",
    ["Metropolis"] = "Metropolis",
    ["Outer_Expanse"] = "Outer Expanse",
    ["Pipeyard_Center"] = "Pipeyard",
    ["Sump_Tunnel"] = "Pipeyard",
    ["Pipe_Filter"] = "Pipeyard",

    ["Salination"] = "Salination",
    ["Fetid_Glen"] = "Fetid Glen",
    ["Cold_Storage"] = "Cold Storage",
    ["Heat_Ducts"] = "Heat Ducts",
    ["Aether_Ridge"] = "Aether Ridge",
    ["The_Surface"] = "The Surface",
    ["Badlands"] = "Badlands",
    ["Migration_Path_West"] = "Migration Path",
    ["Migration_Path_East"] = "Migration Path",
    ["Pillar_Grove"] = "Pillar Grove",
    ["Signal_Spires"] = "Signal Spires",
    ["Coral_Caves_East"] = "Coral Caves",
    ["Turbulent_Pump"] = "Turbulent Pump",
    ["Rusted_Wrecks"] = "Rusted Wrecks",
    ["Torrential_Railways"] = "Torrential Railways",
    ["Sunbaked_Alley"] = "Sunbaked Alley",
    ["Stormy_Coast"] = "Stormy Coast",
    ["Shrouded_Stacks"] = "Shrouded Stacks",
    ["Torrid_Desert"] = "Torrid Desert",
    ["Desolate_Tract"] = "Desolate Tract",
    ["Verdant_Waterways"] = "Verdant Waterways",
    ["Fractured_Gateways"] = "Fractured Gateways"
}

CAMPAIGN_NAMING =
{
    [0] = "Monk",
    [1] = "Survivor",
    [2] = "Hunter",
    [3] = "Gourmand",
    [4] = "Artificer",
    [5] = "Rivulet",
    [6] = "Spearmaster",
    [7] = "Saint",
    [8] = "Thanks, Andrew",
    [9] = "Watcher"
}

CAMPAIGN_ARCHIPELAGO =
{
    ["Yellow"] = 0,
    ["White"] = 1,
    ["Red"] = 2,
    ["Gourmand"] = 3,
    ["Artificer"] = 4,
    ["Rivulet"] = 5,
    ["Spear"] = 6,
    ["Saint"] = 7,
    ["Inv"] = 8,
    ["Watcher"] = 9
}

CAMPAIGN_NAMES = 
{
    [0] = "monk",
    [1] = "survivor",
    [2] = "hunter",
    [3] = "gourmand",
    [4] = "arti",
    [5] = "riv",
    [6] = "spearmaster",
    [7] = "saint",
    [8] = "inv",
    [9] = "watcher"
}

CAMPAIGN_NUMBERS = 
{
    ["monk"] = 0,
    ["survivor"] = 1,
    ["hunter"] = 2,
    ["gourmand"] = 3,
    ["arti"] = 4,
    ["riv"] = 5,
    ["spearmaster"] = 6,
    ["saint"] = 7,
    ["inv"] = 8,
    ["watcher"] = 9
}

SLUGCAT_RESET_CODES = {
    "nothunter", 
    "notarti", 
    "notspearmaster", 
    "notsaint", 
    "notriv", 
    "notinv",
    "crunch",
    "notwatcher"
}

SLUGCAT_CODES = 
{
    ["monk"] = {"nothunter", "notarti", "notspearmaster", "notsaint", "notriv", "notinv", "notwatcher"},
    ["survivor"] = {"nothunter", "notarti", "notspearmaster", "notsaint", "notriv", "notinv", "notwatcher"},
    ["hunter"] = {"notarti", "crunch", "notspearmaster", "notsaint", "notriv", "notinv", "notwatcher"},
    ["gourmand"] = {"nothunter",  "notarti", "crunch", "notspearmaster", "notsaint", "notriv", "MSC", "notinv", "notwatcher"},
    ["arti"] = {"nothunter", "crunch", "notspearmaster", "notsaint", "notriv", "MSC", "notinv", "notwatcher"},
    ["riv"] = {"nothunter",  "notarti", "notspearmaster", "notsaint", "MSC", "notinv", "notwatcher"},
    ["spearmaster"] = {"nothunter",  "notarti", "crunch", "notsaint", "notriv", "MSC", "notinv", "notwatcher"},
    ["saint"] = {"nothunter",  "notarti", "notspearmaster", "notriv", "MSC", "notinv", "notwatcher"},
    ["inv"] = {"nothunter",  "notarti", "crunch", "notspearmaster", "notsaint", "notriv", "MSC", "notwatcher"},
    ["watcher"] = {"nothunter",  "notarti", "notspearmaster", "notsaint", "notriv", "Watcher_DLC"}
}

SAINT_TABLE =
{
    ["Outskirts"] = "Suburban Drifts",
    ["Industrial Complex"] = "Icy Monument",
    ["Chimney Canopy"] = "Solitary Towers",
    ["Farm Arrays"] = "Desolate Fields",
    ["Subterranean"] = "Primordial Underground",
    ["Garbage Wastes"] = "Glacial Wasteland",
    ["Pipeyard"] = "Barren Conduits",
    ["Sky Islands"] = "Windswept Spires",
    ["Shoreline"] = "Frigid Coast"
}

INV_TABLE = 
{
    ["Outskirts"] = "i forgot to make this map, sorry",
    ["Drainage System"] = "Painage System",
    ["Garbage Wastes"] = "Nachos Will Never Be the Same",
    ["Pipeyard"] = "TOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOBS",
    ["The Exterior"] = "Tower of Gains",
    ["Five Pebbles"] = "Pebbsi"
}

TABS_MAPPING =
{
    ["cc"] = "Chimney Canopy",
    ["ds"] = "Drainage System",
    ["gw"] = "Garbage Wastes",
    ["hi"] = "Industrial Complex",
    ["lf"] = "Farm Arrays",
    ["sb"] = "Subterranean",
    ["sh"] = "Shaded Citadel",
    ["si"] = "Sky Islands",
    ["sl"] = "Shoreline",
    ["ss"] = "Five Pebbles",
    ["su"] = "Outskirts",
    ["uw"] = "The Exterior",
    ["cl"] = "Silent Construct",
    ["dm"] = "Looks to the Moon",
    ["hr"] = "Rubicon",
    ["lc"] = "Metropolis",
    ["lm"] = "Waterfront Facility",
    ["ms"] = "Submerged Superstructure",
    ["oe"] = "Outer Expanse",
    ["rm"] = "The Rot",
    ["ug"] = "Undergrowth",
    ["vs"] = "Pipeyard",
    ["wara"] = "Shattered Terrace",
    ["warb"] = "Salination",
    ["warc"] = "Fetid Glen",
    ["ward"] = "Cold Storage",
    ["ware"] = "Heat Ducts",
    ["warf"] = "Aether Ridge",
    ["warg"] = "The Surface",
    ["waua"] = "Ancient Urban",
    ["wbla"] = "Badlands",
    ["wdsr"] = "Decaying Tunnels",
    ["wgwr"] = "Infested Wastes",
    ["whir"] = "Corrupted Factories",
    ["wora"] = "Outer Rim",
    ["wpta"] = "Signal Spires",
    ["wrfa"] = "Coral Caves",
    ["wrfb"] = "Turbulent Pump",
    ["wrra"] = "Rusted Wrecks",
    ["wrsa"] = "Daemon",
    ["wska"] = "Torrential Railways",
    ["wskb"] = "Sunbaked Alley",
    ["wskc"] = "Stormy Coast",
    ["wskd"] = "Shrouded Stacks",
    ["wssr"] = "Unfortunate Evolution",
    ["wsur"] = "Crumbling Fringes",
    ["wtda"] = "Torrid Desert",
    ["wtdb"] = "Desolate Tract",
    ["wvwa"] = "Verdant Waterways",
    ["wvwb"] = "Fractured Gateway",
    ["wpga"] = "Pillar Grove",
    ["wmpa"] = "Migration Path"
}
