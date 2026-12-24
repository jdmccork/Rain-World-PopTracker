# Use this script if creatures or placed objects need to be updated.

data = {}  # Populate with output from APWorld's data.py or the related generate script


from collections import defaultdict

spawnerResult = defaultdict(lambda: defaultdict(lambda: defaultdict(set)))
entityResult = defaultdict(lambda: defaultdict(lambda: defaultdict(set)))

scugflags = {
    "Vanilla": {
        0: "monk",
        1: "survivor",
        2: "hunter",
        3: "gourmand",
        4: "arti",
        5: "riv",
        6: "spearmaster",
        7: "saint",
        8: "inv",
        9: "watcher",
    },
    "MSC": {
        0: "monk_msc",
        1: "survivor_msc",
        2: "hunter_msc",
        3: "gourmand",
        4: "arti",
        5: "riv",
        6: "spearmaster",
        7: "saint",
        8: "inv",
        9: "watcher",
    },
    "MSC_Watcher": {
        0: "monk_msc",
        1: "survivor_msc",
        2: "hunter_msc",
        3: "gourmand",
        4: "arti",
        5: "riv",
        6: "spearmaster",
        7: "saint",
        8: "inv",
        9: "watcher",
    },
    "Watcher": {
        0: "monk",
        1: "survivor",
        2: "hunter",
        3: "gourmand",
        4: "arti",
        5: "riv",
        6: "spearmaster",
        7: "saint",
        8: "inv",
        9: "watcher",
    },
}

scugorder = {
    "monk": 0,
    "monk_msc": 1,
    "survivor": 2,
    "survivor_msc": 3,
    "hunter": 4,
    "hunter_msc": 5,
    "gourmand": 6,
    "arti": 7,
    "riv": 8,
    "spearmaster": 9,
    "saint": 10,
    "inv": 11,
    "watcher": 12,
}

objectRenames = {
    "CicadaA": "squidcada",
    "CicadaB": "squidcada",
    "DropBug": "dropwig",
    "ZoopLizard": "strawberrylizard",
    "BigNeedleWorm": "noodlefly",
    "SmallNeedleWorm": "noodlefly",
    "SmallCentipede": "centipede",
    "SpitLizard": "caramellizard",
    "PoleMimic": "poleplant",
    "TentaclePlant": "monsterkelp",
    "ScavengerElite": "scavenger",
    "ScavengerTemplar": "scavenger",
    "ScavengerDisciple": "scavenger",
    "TubeWorm": "grappleworm",
    "AquaCenti": "aquapede",
    "BigEel": "leviathan",
    "DaddyLongLegs": "rot",
    "BrotherLongLegs": "rot",
    "TerrorLongLegs": "rot",
    "WaterNut": "bubblefruit",
    "DangleFruit": "bluefruit",
    "DeadVultureGrub": "vulturegrub",
    "SeedCob": "popcorn",
    "PlacedRats": "rat",
    "PlacedBoxWorm": "firespritelarva",
    "LillyPuck": "lilypuck",
    "SandGrubNetwork": "sandgrub",
}

regionMappings = {
    "CC": (
        "Chimney_Canopy",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "DS": (
        "Drainage_System",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "GW": (
        "Garbage_Wastes",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "HI": (
        "Industrial_Complex",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "LF": (
        "Farm_Arrays",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "SB": (
        "Subway",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "SH": (
        "Shaded_Citadel_Dark",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "SI": (
        "Sky_Islands",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "SL": (
        "Shore",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "SS": (
        "Five_Pebbles",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "inv",
            "watcher",
        },
    ),
    "SU": (
        "Outskirts_Center",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "UW": (
        "The_Wall",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "inv",
            "watcher",
        },
    ),
    "CL": ("Shaded_Citadel_Dark", {"saint"}),
    "DM": ("Looks_to_the_Moon", {"arti", "spearmaster"}),
    "HR": (
        "Rubicon",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "LC": (
        "Metropolis",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "LM": ("Shore", {"arti", "spearmaster"}),
    "MS": (
        "Submerged_Superstructure",
        {
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "riv",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "OE": (
        "Outer_Expanse",
        {
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "RM": ("Five_Pebbles", {"riv"}),
    "UG": (
        "Drainage_System",
        {
            "monk",
            "survivor",
            "hunter",
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "VS": (
        "Pipeyard_Center",
        {
            "monk_msc",
            "survivor_msc",
            "hunter_msc",
            "gourmand",
            "arti",
            "riv",
            "spearmaster",
            "saint",
            "inv",
            "watcher",
        },
    ),
    "WARA": ("Shattered_Terrace", {"watcher"}),
    "WARB": ("Salination", {"watcher"}),
    "WARC": ("Fetid_Glen", {"watcher"}),
    "WARD": ("Cold_Storage", {"watcher"}),
    "WARE": ("Heat_Ducts", {"watcher"}),
    "WARF": ("Aether_Ridge", {"watcher"}),
    "WARG": ("The_Surface", {"watcher"}),
    "WAUA": ("Ancient_Urban", {"watcher"}),
    "WBLA": ("Badlands", {"watcher"}),
    "WDSR": ("Decaying_Tunnels", {"watcher"}),
    "WGWR": ("Infested_Wastes", {"watcher"}),
    "WHIR": ("Corrupted_Factories", {"watcher"}),
    "WORA": ("Outer_Rim", {"watcher"}),
    "WPTA": ("Signal_Spires", {"watcher"}),
    "WRFA": ("Coral_Caves_East", {"watcher"}),
    "WRFB": ("Turbulent_Pump", {"watcher"}),
    "WRRA": ("Rusted_Wrecks", {"watcher"}),
    "WRSA": ("Daemon", {"watcher"}),
    "WSKA": ("Torrential_Railways", {"watcher"}),
    "WSKB": ("Sunbaked_Alley", {"watcher"}),
    "WSKC": ("Stormy_Coast", {"watcher"}),
    "WSKD": ("Shrouded_Stacks", {"watcher"}),
    "WSSR": ("Unfortunate_Evolution", {"watcher"}),
    "WSUR": ("Crumbling_Fringes", {"watcher"}),
    "WTDA": ("Torrid_Desert", {"watcher"}),
    "WTDB": ("Desolate_Tract", {"watcher"}),
    "WVWA": ("Verdant_Waterways", {"watcher"}),
    "WVWB": ("Fractured_Gateways", {"watcher"}),
    "WPGA": ("Pillar_Grove", {"watcher"}),
    "WMPA": ("Migration_Path", {"watcher"}),
}

roomoverride = {
    "SU_C04": "Above_Spawn",
    "SU_A41": "Above_Spawn",
    "SU_A42": "Above_Spawn",
    "SU_A44": "Above_Spawn",
    "SU_A43": "Above_Spawn",
    "SB_A10": "Chasm",
    "SB_F03": "Chasm",
    "SB_TOPSIDE": "Chasm",
    "SB_S09": "Chasm",
    "GATE_LF_SB[SB]": "Chasm",
    "SB_C05": "Filtration_System",
    "SB_C06": "Filtration_System",
    "SB_S03": "Filtration_System",
    "SB_S04": "Filtration_System",
    "SB_D04": "Filtration_System",
    "SB_F02": "Filtration_System",
    "SB_I01": "Filtration_System",
    "SB_E07": "Filtration_System",
    "SB_C10": "Filtration_System",
    "SB_S01": "Filtration_System",
    "SB_B04": "Filtration_System",
    "SB_S10": "Filtration_System",
    "SB_G04": "Filtration_System",
    "GATE_SB_VS[SB]": "Filtration_System",
    "SB_F01": "Filtration_System",
    "SB_J03": "Filtration_System",
    "GATE_DS_SB[SB]": "Filtration_System",
    "SB_S02": "Filtration_System",
    "GATE_SS_UW[SS]": "Access_Tunnel",
    "SS_D08": "Access_Tunnel",
    "SS_S04": "Access_Tunnel",
    "SS_E08": "Access_Tunnel",
    "SS_D07": "Access_Tunnel",
    "SS_AI": "Access_Tunnel",
    "VS_C10": "Pipe_Filter",
    "VS_C12": "Pipe_Filter",
    "VS_C11": "Pipe_Filter",
    "VS_E02": "Pipe_Filter",
    "VS_B06": "Pipe_Filter",
    "BS_S03": "Pipe_Filter",
    "VS_H01": "Pipe_Filter",
    "GATE_SB_VS[VS]": "Pipe_Filter",
    "VS_S03": "Pipe_Filter",
    "VS_A09": "Sump_Tunnel",
    "VS_A10": "Sump_Tunnel",
    "VS_B13": "Sump_Tunnel",
    "VS_S06": "Sump_Tunnel",
    "VS_B15": "Sump_Tunnel",
    "VS_A11": "Sump_Tunnel",
    "VS_B14": "Sump_Tunnel",
    "VS_A12": "Sump_Tunnel",
    "VS_A15": "Sump_Tunnel",
    "VS_B18": "Sump_Tunnel",
    "VS_D05": "Sump_Tunnel",
    "VS_C08": "Sump_Tunnel",
    "VS_E01": "Sump_Tunnel",
    "VS_B05": "Sump_Tunnel",
    "VS_D02": "Sump_Tunnel",
    "VS_S02": "Sump_Tunnel",
    "GATE_SL_VS[VS]": "Sump_Tunnel",
    "UW_C04": "Underhang",
    "UW_D05": "Underhang",
    "UW_A04": "Underhang",
    "UW_C02": "Underhang",
    "UW_C02RIV": "Underhang",
    "UW_D05RIV": "Underhang",
    "UW_A04RIV": "Underhang",
    "UW_A05": "The_Leg",
    "UW_C01": "The_Leg",
    "UW_A03": "The_Leg",
    "UW_A10": "The_Leg",
    "UW_J01": "The_Leg",
    "UW_I01": "The_Leg",
    "UW_C08": "The_Leg",
    "GATE_UW_SS[UW]": "The_Leg",
    "UW_A11": "The_Leg",
    "UW_S02": "The_Leg",
    "UW_A06": "The_Leg",
    "UW_E04": "The_Leg",
    "UW_A08": "The_Leg",
    "UW_C03": "The_Leg",
    "UW_D04": "The_Leg",
    "UW_B01": "The_Leg",
    "UW_S07": "The_Leg",
    "UW_PREGATE": "The_Leg",
    "GATE_UW_SL[UW]": "The_Leg",
    "UW_D03": "The_Leg",
    "UW_E03": "The_Leg",
    "UW_A09": "The_Leg",
    "UW_S06": "The_Leg",
    "UW_C06": "The_Leg",
    "UW_E02": "The_Leg",
    "UW_A07": "The_Leg",
    "UW_D02": "The_Leg",
    "UW_S05": "The_Leg",
    "GATE_SH_UW[UW]": "The_Leg",
    "UW_A05RIV": "The_Leg",
    "UW_C01RIV": "The_Leg",
    "UW_A11RIV": "The_Leg",
    "UW_J02RIV": "The_Leg",
    "UW_A06RIV": "The_Leg",
    "UW_E04RIV": "The_Leg",
    "GATE_UW_SL[SL]": "The_Precipice",
    "SL_BRIDGEEND": "The_Precipice",
    "SL_S13": "The_Precipice",
    "SL_EDGE01": "The_Precipice",
    "SL_EDGE02": "The_Precipice",
    "SL_BRIDGE01": "The_Precipice",
}

unique_spawns = set()

for dlc, dlcdata in data.items():
    if dlc == "SPECIAL":
        continue
    for region, regiondata in dlcdata.items():
        for room, roomdata in regiondata.items():
            regionname = roomoverride.get(room) or regionMappings[region][0]
            scug_override = regionMappings[region][1]

            if dlc == "Vanilla":
                scug_override = scug_override & {"monk", "survivor", "hunter"}
            if dlc == "Watcher":
                scug_override = scug_override & {
                    "monk",
                    "survivor",
                    "hunter",
                    "watcher",
                }

            if blacklist := roomdata.get("blacklist"):
                scug_override = scug_override - {
                    scugflags[dlc][i]
                    for i in range(blacklist.bit_length())
                    if ((1 << i) & blacklist)
                }

            if whitelist := roomdata.get("whitelist"):
                scug_override = {
                    scugflags[dlc][i]
                    for i in range(whitelist.bit_length())
                    if ((1 << i) & whitelist)
                }

            if spawners := roomdata.get("spawners"):
                if normalspawns := spawners.get("normal"):
                    for spawn, scugs in normalspawns.items():
                        unique_spawns.add(objectRenames.get(spawn) or spawn.lower())
                        spawnerResult[regionname][
                            objectRenames.get(spawn) or spawn.lower()
                        ]["normal"].update(
                            {
                                scugflags[dlc][i]
                                for i in range(scugs.bit_length())
                                if ((1 << i) & scugs)
                            }
                            & scug_override
                        )
                if (
                    lineagespawns := (spawners.get("lineage_start") or {})
                    | (spawners.get("lineage_mid") or {})
                    | (spawners.get("lineage_end") or {})
                ):
                    for spawn, scugs in lineagespawns.items():
                        unique_spawns.add(objectRenames.get(spawn) or spawn.lower())
                        spawnerResult[regionname][
                            objectRenames.get(spawn) or spawn.lower()
                        ]["lineage"].update(
                            {
                                scugflags[dlc][i]
                                for i in range(scugs.bit_length())
                                if ((1 << i) & scugs)
                            }
                            & scug_override
                        )
                if precyclespawns := spawners.get("precycle"):
                    for spawn, scugs in precyclespawns.items():
                        unique_spawns.add(objectRenames.get(spawn) or spawn.lower())
                        spawnerResult[regionname][
                            objectRenames.get(spawn) or spawn.lower()
                        ]["precycle"].update(
                            {
                                scugflags[dlc][i]
                                for i in range(scugs.bit_length())
                                if ((1 << i) & scugs)
                            }
                            & scug_override
                        )
            if "SWARMROOM" in (roomdata.get("tags") or {}):
                spawnerResult[regionname]["batfly"]["normal"] = {
                    "monk",
                    "monk_msc",
                    "survivor",
                    "hunter",
                    "survivor_msc",
                    "hunter_msc",
                    "gourmand",
                    "arti",
                    "riv",
                    "spearmaster",
                    "saint",
                    "inv",
                    "watcher",
                } & scug_override
            if objects := roomdata.get("objects"):
                for thing, objectdata in objects.items():
                    validscugs = {}

                    # Filter out scugs that don't have this in the room
                    if filt := objectdata.get("filter") and filt != 0:
                        scug_override = scug_override - {
                            scugflags[dlc][i]
                            for i in range(filt.bit_length())
                            if ((1 << i) & filt)
                        }

                    # Add scugs that do have it in the room
                    if (
                        whitelist := objectdata.get("whitelist")
                    ) and whitelist != roomdata.get("alted"):
                        validscugs = {
                            scugflags[dlc][i]
                            for i in range(whitelist.bit_length())
                            if ((1 << i) & whitelist)
                        } & scug_override
                    else:
                        validscugs = scug_override

                    entityResult[regionname][objectRenames.get(thing) or thing.lower()][
                        dlc
                    ].update(validscugs)


from contextlib import redirect_stdout

with open("out.txt", "w") as f, redirect_stdout(f):
    for region, regiondata in entityResult.items():
        for thing, scugs in regiondata.items():
            normal = '", "'.join(
                sorted(
                    (scugs.get("Vanilla") or set())
                    | (scugs.get("Watcher") or set())
                    | (scugs.get("MSC") or set())
                    | (scugs.get("MSC_Watcher") or set()),
                    key=lambda scug: scugorder[scug],
                )
            )
            if normal != "":
                normal = '"' + normal + '"'

            print(
                '        Placeable:new("{0}", "{1}", {{{2}}}),'.format(
                    region, thing, normal
                )
            )
    for region, regiondata in spawnerResult.items():
        for creature, scugs in regiondata.items():
            normal = '", "'.join(
                sorted((scugs.get("normal") or {}), key=lambda scug: scugorder[scug])
            )

            if normal != "":
                normal = '"' + normal + '"'

            precycle = '", "'.join(
                sorted(
                    (scugs.get("precycle") or set()) - (scugs.get("normal") or set()),
                    key=lambda scug: scugorder[scug],
                )
            )

            if precycle != "":
                precycle = '"' + precycle + '"'

            lineage = '", "'.join(
                sorted(
                    (scugs.get("lineage") or set()) - (scugs.get("normal") or set()),
                    key=lambda scug: scugorder[scug],
                )
            )

            if lineage != "":
                lineage = '"' + lineage + '"'

            print(
                '        Creature:new("{0}", "{1}", {{{2}}}, {{{3}}}, {{{4}}}),'.format(
                    region, creature, normal, precycle, lineage
                )
            )
