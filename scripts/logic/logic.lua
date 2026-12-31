-- debugging info
gatelogicdebug = false
regiondebug = false
scugdebug = false
logicdebug = false

-- defaults
DEBUG_MODE = false
DEFAULT_SCUG = "arti"
SHELTER_SANITY = true
FLOWER_SANITY = true
FOOD_QUEST = true
SUB_SANITY = 2
DEFAULT_MSC = true
DEFAULT_DEV_CHECKS = true

function gateprint(...)
    if gatelogicdebug then
        print(...)
    end
end
function regionprint(...)
    if regiondebug then
        print(...)
    end
end
function scugprint(...)
    if scugdebug then
        print(...)
    end
end
function logicprint(...)
    if logicdebug then
        print(...)
    end
end

-- for manually adjusting dlc settings if tracker isn't connected to AP
dlcplaceholder = Tracker:FindObjectForCode("MSC").Active
function dlcselect()
    if Tracker:FindObjectForCode("scug").CurrentStage > 2 and Tracker:FindObjectForCode("scug").CurrentStage ~= 9 then
        Tracker:FindObjectForCode("vanilla").Active = false
        Tracker:FindObjectForCode("MSC").Active = true
        dlcscug = true
        return
    elseif dlcscug == true then
        Tracker:FindObjectForCode("MSC").Active = dlcplaceholder
        Tracker:FindObjectForCode("vanilla").Active = not dlcplaceholder
        dlcscug = false
    end
    if Tracker:FindObjectForCode("MSC").Active and (Tracker:FindObjectForCode("MSC").Active ~= dlcplaceholder) then
        Tracker:FindObjectForCode("vanilla").Active = false
        dlcplaceholder = Tracker:FindObjectForCode("MSC").Active
    elseif Tracker:FindObjectForCode("MSC").Active == false and
        (Tracker:FindObjectForCode("MSC").Active ~= dlcplaceholder) then
        Tracker:FindObjectForCode("vanilla").Active = true
        dlcplaceholder = Tracker:FindObjectForCode("MSC").Active
    end
end

ScriptHost:AddWatchForCode("DLC Change", "MSC", dlcselect)

-- for updating the Slugcat campaign settings
function characterselect()
    activecampaign = CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage]
    if character ~= Tracker:FindObjectForCode("scug").CurrentStage then
        scugprint("Checking Campaign")

        if (Tracker:FindObjectForCode(CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage]).Active == false) then
            scugplaceholder = character

            scugprint(string.format("%s is NOT active, but it should be",
                CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage]))
            scugprint(string.format("%s was the previous character,deactivating", CAMPAIGN_NAMES[character]))

            Tracker:FindObjectForCode(CAMPAIGN_NAMES[character]).Active = false

            scugprint(string.format("%s should be deactivated, activating %s", CAMPAIGN_NAMES[scugplaceholder],
                CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage]))

            Tracker:FindObjectForCode(CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage]).Active = true

            scugprint(string.format("%s has been activated",
                CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage]))

            character = Tracker:FindObjectForCode("scug").CurrentStage
            activecampaign = CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage]

            scugprint(string.format("%s is the new placeholder", CAMPAIGN_NAMES[character]))
        else
            scugprint(string.format("%s is the current stage, Active state: %s",
                CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage], Tracker:FindObjectForCode(
                    CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage]).Active))

            character = Tracker:FindObjectForCode("scug").CurrentStage
            activecampaign = CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage]
        end

        if not CONNECTION_STATUS then
            local default_spawn = get_default_spawn(character)
            Tracker:FindObjectForCode(string.format("%s_spawn_region", default_spawn)).Active = true
        end
    else
        for names, code in pairs(CAMPAIGN_NAMES) do
            if Tracker:FindObjectForCode(code).Active and (code ~= activecampaign) then
                scugprint(string.format("There are two active campaigns! %s needs to be overwritten with %s",
                    activecampaign, code))
                Tracker:FindObjectForCode(activecampaign).Active = false
                scugprint(string.format("Turned off %s, setting campaign to stage %s", activecampaign, names))
                character = names
                activecampaign = code
                Tracker:FindObjectForCode("scug").CurrentStage = names
                scugprint(string.format("scug stage set to %s", names))
                if not CONNECTION_STATUS then
                    local default_spawn = get_default_spawn(character)
                    Tracker:FindObjectForCode(string.format("%s_spawn_region", default_spawn)).Active = true
                end
            end
        end
    end

    reset_slugcat_codes()
    for i, code in ipairs(SLUGCAT_CODES[activecampaign]) do
        if type(code) == "string" then
            Tracker:FindObjectForCode(code).Active = true
        else
            Tracker:FindObjectForCode(code[1]).CurrentStage = code[2]
        end
    end

    dlcselect()

end

ScriptHost:AddWatchForCode("Scug Change", "scug", characterselect)
ScriptHost:AddWatchForCode("campaign Change", "campaign", characterselect)

function reset_slugcat_codes()
    for _, code in ipairs(SLUGCAT_RESET_CODES) do
        Tracker:FindObjectForCode(code).Active = false
    end
end

-- for determining how many wanderer pips you should have access to
function available_regions(n)
    if Tracker:ProviderCountForCode("region") >= tonumber(n) then
        return AccessibilityLevel.Normal
    end
    if Tracker:ProviderCountForCode("region-ool") >= tonumber(n) then
        return AccessibilityLevel.SequenceBreak
    end
    return AccessibilityLevel.None
end

function nomadaccess()
    return available_regions(Tracker:FindObjectForCode("nomad_difficulty").AcquiredCount)
end

function has_access(region)
    return Tracker:FindObjectForCode(string.format("%s", region)).CurrentStage > 1
end

function monkaccess()
    local in_logic = {}
    local scug = CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage]

    if contains({"spearmaster", "arti", "hunter"}, scug) then
        for region, access in pairs(get_region_accessiblity()) do
            if access >= 2 and contains({"Farm_Arrays", "Sky_Islands", "Super_Structure", "Looks_to_the_Moon"}, region) then
                return AccessibilityLevel.Normal
            end
        end
        return AccessibilityLevel.SequenceBreak
    end

    for region, access in pairs(get_region_accessiblity()) do
        if (access == 1 and not is_ool) or access >= 2 then
            local objects = get_objects(scug, region, Tracker:FindObjectForCode("MSC").Active)
            for _, object in pairs(objects) do
                if contains(MONK_FOODS, object.name) and object:isEdible(scug) and
                    (not object.isExtremeThreat or Tracker:FindObjectForCode("extreme_threats").Active) then
                    if access >= 2 then
                        in_logic[object.name] = true
                    else
                        in_logic[object.name] = false
                    end
                end
            end
        end
    end

    local counter = 0
    local oolcounter = 0
    for _, state in pairs(in_logic) do
        if state then
            counter = counter + 1
        else
            oolcounter = oolcounter + 1
        end
    end

    if counter >= tonumber(Tracker:FindObjectForCode("hunter_difficulty").AcquiredCount) then
        return AccessibilityLevel.Normal
    elseif counter + oolcounter >= tonumber(Tracker:FindObjectForCode("hunter_difficulty").AcquiredCount) then
        return AccessibilityLevel.SequenceBreak
    end

    return AccessibilityLevel.SequenceBreak
end

function hunteraccess()
    local in_logic = {}
    local scug = CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage]

    for region, access in pairs(get_region_accessiblity()) do
        if (access == 1 and not is_ool) or access >= 2 then
            local objects = get_objects(scug, region, Tracker:FindObjectForCode("MSC").Active)
            for _, object in pairs(objects) do
                if contains(HUNTER_FOODS, object.name) and object:isEdible(scug) and
                    (not object.isExtremeThreat or Tracker:FindObjectForCode("extreme_threats").Active) then
                    if access >= 2 then
                        in_logic[object.name] = true
                    else
                        in_logic[object.name] = false
                    end
                end
            end
        end
    end

    local counter = 0
    local oolcounter = 0
    for _, state in pairs(in_logic) do
        if state then
            counter = counter + 1
        else
            oolcounter = oolcounter + 1
        end
    end

    if counter >= tonumber(Tracker:FindObjectForCode("hunter_difficulty").AcquiredCount) then
        return AccessibilityLevel.Normal
    elseif counter + oolcounter >= tonumber(Tracker:FindObjectForCode("hunter_difficulty").AcquiredCount) then
        return AccessibilityLevel.SequenceBreak
    end

    return AccessibilityLevel.SequenceBreak
end

function hasFood(food)
    if food == "redcentipede" and CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage] == "watcher" then
        return Tracker:FindObjectForCode("rot_logic").CurrentStage == 2
    end
    if food == "dandelionPeach" and CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage] == "saint" then
        return Tracker:FindObjectForCode("goal").CurrentStage ~= 3
    end
    return contains(FOOD_TABLE[food], CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage])
end

function getFood(food)
    local is_ool = false
    local scug = CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage]
    for region, access in pairs(get_region_accessiblity()) do
        if (access == 1 and not is_ool) or access >= 2 then
            local objects = get_objects(scug, region, Tracker:FindObjectForCode("MSC").Active)
            for _, object in pairs(objects) do
                if object.name == food and object:isEdible(scug) then
                    if access >= 2 and object.scug[scug] and
                        (not object.isExtremeThreat or Tracker:FindObjectForCode("extreme_threats").Active) then
                        return AccessibilityLevel.Normal
                    else
                        is_ool = true
                    end
                end
            end
        end
    end
    if is_ool then
        return AccessibilityLevel.SequenceBreak
    end

    return AccessibilityLevel.None
end

--- To be implemented for use with dragon slayer.
function getDragonAccess()
    local lizards = {"bluelizard", "pinklizard", "greenlizard", "yellowlizard", "blacklizard", "whitelizard",
                     "redlizard", "cyanlizard", "strawberrylizard", "caramellizard"}
    local in_logic = {}

    for region, access in pairs(get_region_accessiblity()) do
        if (access == 1 and not is_ool) or access >= 2 then
            local objects = get_objects(CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage], region,
                Tracker:FindObjectForCode("MSC").Active)
            for _, object in pairs(objects) do
                if contains(lizards, object.name) then
                    if access >= 2 and object.scug[CAMPAIGN_NAMES[Tracker:FindObjectForCode("scug").CurrentStage]] and
                        (not object.isExtremeThreat or Tracker:FindObjectForCode("extreme_threats").Active) then
                        in_logic[object.name] = true
                    else
                        in_logic[object.name] = false
                    end
                end
            end
        end
    end

    local counter = 0
    local oolcounter = 0
    for _, state in pairs(in_logic) do
        if state then
            counter = counter + 1
        else
            oolcounter = oolcounter + 1
        end
    end

    if counter >= 5 then
        return AccessibilityLevel.Normal
    elseif counter + oolcounter >= 5 then
        return AccessibilityLevel.SequenceBreak
    end

    return AccessibilityLevel.None
end

function chieftainaccess()
    if Tracker:FindObjectForCode("chieftain_difficulty").Active then
        local access = math.max(Tracker:FindObjectForCode("Outskirts_Center").CurrentStage,
            Tracker:FindObjectForCode("Farm_Arrays").CurrentStage,
            Tracker:FindObjectForCode("Outer_Expanse").CurrentStage,
            Tracker:FindObjectForCode("Drainage_System").CurrentStage,
            Tracker:FindObjectForCode("Garbage_Wastes").CurrentStage,
            Tracker:FindObjectForCode("Shaded_Citadel_Saint").CurrentStage, 1)
        if access == 1 then
            return AccessibilityLevel.SequenceBreak
        else
            return AccessibilityLevel.Normal
        end
    else
        return AccessibilityLevel.Normal
    end
end

function getMotherAccess()
    local in_logic = 0
    local out_logic = false

    for _, region in ipairs({"Industrial_Complex", "Drainage_System", "Garbage_Wastes", "Shaded_Citadel",
                             "Chimney_Canopy", "Sky_Islands", "Farm_Arrays", "Subterranean", "Pipeyard"}) do
        local region_access = Tracker:FindObjectForCode(region).CurrentStage
        if region_access > 1 then
            in_logic = in_logic + 1
            out_logic = true
        elseif region_access == 1 then
            out_logic = true
        end
    end
    if in_logic >= 2 then
        return AccessibilityLevel.Normal
    elseif out_logic then
        return AccessibilityLevel.SequenceBreak
    end
    return AccessibilityLevel.None
end

function echoaccess()
    if Tracker:FindObjectForCode("saint").Active then
        return true
    elseif Tracker:FindObjectForCode("echo_difficulty").CurrentStage == 1 then
        if Tracker:FindObjectForCode("Karma").CurrentStage >= 4 then
            return true
        else
            return false
        end
    else
        return true
    end
end

function submergedvis()
    -- Submerged doesn't exist for scugs with Waterfront Facility
    if Tracker:FindObjectForCode("arti").Active or Tracker:FindObjectForCode("spearmaster").Active or
        Tracker:FindObjectForCode("watcher").Active then
        return false
        -- Riv has checks in submerged forced for story goal
    elseif Tracker:FindObjectForCode("riv").Active and Tracker:FindObjectForCode("goal").CurrentStage == 1 then
        return true
    elseif (Tracker:FindObjectForCode("aquatic-perk-option").Active or Tracker:FindObjectForCode("riv").Active) and
        Tracker:FindObjectForCode("subsanity").CurrentStage == 1 then
        return true
    elseif Tracker:FindObjectForCode("subsanity").CurrentStage == 2 then
        return true
    end
    return false
end

function metrovis()
    if Tracker:FindObjectForCode("watcher").Active or Tracker:FindObjectForCode("saint").Active then
        return false
    elseif Tracker:FindObjectForCode("arti").Active then
        return true
    elseif Tracker:FindObjectForCode("jump-perk-option").Active and
        Tracker:FindObjectForCode("metrosanity").CurrentStage == 1 then
        return true
    elseif Tracker:FindObjectForCode("metrosanity").CurrentStage == 2 then
        return true
    end
    return false
end

function outervis()
    if Tracker:FindObjectForCode("MSC").Active then
        if Tracker:FindObjectForCode("monk").Active or Tracker:FindObjectForCode("survivor").Active or
            Tracker:FindObjectForCode("gourmand").Active then
            return true
        end
    end
    return false
end

function lttmvis()
    return Tracker:FindObjectForCode("spearmaster").Active
end

function is_glowing()
    if Tracker:FindObjectForCode("glow-option").Active or Tracker:FindObjectForCode("glow-item").Active then
        logicprint("Has glow setting/item")
        return true
    end
    if Tracker:FindObjectForCode("gourmand").Active or Tracker:FindObjectForCode("inv").Active then
        logicprint("Glowing scug")
        return true
    end
    logicprint("Not glowing")
    return false
end

function bfs_search(graph, starting_node, existing_access)
    local queue = Queue.new()
    Queue.pushright(queue, starting_node)
    local visited = existing_access or {}
    local counter = 0
    -- Check access from the next region in the queue
    repeat
        local region = graph[Queue.popleft(queue)]
        local region_access = region:get_access()

        counter = counter + 1
        if counter > 500 then
            print("Something went wrong and entered a loop. Escaping.")
            return
        end
        if (visited[region.name] or 0) < region_access then
            local movements = region:get_applicable_movement()
            local next_regions = {}

            for _, movement in pairs(movements) do
                local next_region = movement:get_destination(region.name)
                local next_region_access = movement:check_access(region.name)
                if next_regions[next_region] == nil then
                    next_regions[next_region] = next_region_access
                else
                    next_regions[next_region] = math.min(next_region_access, next_regions[next_region])
                end
            end

            for next_region_name, next_region_access in pairs(next_regions) do
                local glow_access = 2
                local next_region = graph[next_region_name]
                if next_region.isdark and not is_glowing() then
                    glow_access = 1
                end

                local new_access = math.min(next_region_access, region_access, glow_access)
                next_region:upgrade_access(new_access)
                -- Make it so that in logic will be calculated first to reduce the chance of calculating a region multiple times
                if new_access >= 2 then
                    Queue.pushleft(queue, next_region_name)
                else
                    Queue.pushright(queue, next_region_name)
                end
            end

        end
        visited[region.name] = region_access
    until Queue.isempty(queue)

    return visited
end

local region_accessiblity = {}

function get_region_accessiblity()
    return region_accessiblity
end

function update_region_logic()
    local starting_regions = {}
    region_accessiblity = {}
    local logic_regions
    if Tracker:FindObjectForCode("watcher").Active then
        logic_regions = get_watcher_regions()
    else
        logic_regions = get_regions()
    end
    for region_name, region in pairs(logic_regions) do
        if region:reset_region() == 3 then
            table.insert(starting_regions, region)
        end
    end

    for _, region in ipairs(starting_regions) do
        region:upgrade_access(3)
        region_accessiblity = bfs_search(logic_regions, region.name, region_accessiblity)
    end

    local parent_access = {}
    for _, region in pairs(logic_regions) do
        region:update_access(region_accessiblity[region.name] or 0)
        for _, parent in pairs(region.parents) do
            parent_access[parent] = math.max(parent_access[parent] or 0, region_accessiblity[region.name] or 0)
        end
    end

    for parent_region, access in pairs(parent_access) do
        local current_access = Tracker:FindObjectForCode(string.format("%s", parent_region)).CurrentStage
        if current_access ~= access then
            regionprint(string.format("Updating parent region %s from %s to %s", parent_region, current_access, access))
            Tracker:FindObjectForCode(string.format("%s", parent_region)).CurrentStage = access
        end
    end
end

function update_spawn_region()
    regionprint("Updating spawn region")
    local spawn_regions = {}
    for room, region in pairs(SPAWN_TABLE) do
        spawn_regions[region] = true
    end

    local starting_region

    for region, _ in pairs(spawn_regions) do
        if Tracker:FindObjectForCode(string.format("%s", region)).CurrentStage == 3 then
            starting_region = region
        end
    end

    local new_spawn
    for region, _ in pairs(spawn_regions) do
        if region ~= starting_region and Tracker:FindObjectForCode(string.format("%s_spawn_region", region)).Active then
            new_spawn = region
        end
    end

    if not starting_region then
        starting_region = get_default_spawn(character)
    end
    if not new_spawn then
        new_spawn = starting_region or get_default_spawn(character)
    end

    if starting_region ~= new_spawn then
        Tracker:FindObjectForCode(string.format("%s", starting_region)).CurrentStage = 0
    end
    Tracker:FindObjectForCode(string.format("%s", new_spawn)).CurrentStage = 3

    update_region_logic()
    if starting_region ~= new_spawn and
        Tracker:FindObjectForCode(string.format("%s_spawn_region", starting_region)).Active then
        Tracker:FindObjectForCode(string.format("%s_spawn_region", starting_region)).Active = false
    end
    if not Tracker:FindObjectForCode(string.format("%s_spawn_region", new_spawn)).Active then
        Tracker:FindObjectForCode(string.format("%s_spawn_region", new_spawn)).Active = true
    end

    regionprint("Updated spawn region from", starting_region, "to", new_spawn)
end

-- Things that can cause gate logic to change
ScriptHost:AddWatchForCode("Code related to region logic updated", "region_logic", update_region_logic)
ScriptHost:AddWatchForCode("Spawn region has changed", "spawn_region", update_spawn_region)

function passage_check(needs_enabled)
    local passage_settings = Tracker:FindObjectForCode("passage_progress").CurrentStage
    local survivor_reached = Tracker:FindObjectForCode("Karma").CurrentStage >= 4
    if passage_settings == 2 then
        return true
    elseif passage_settings == 1 and needs_enabled then
        return true
    end

    return survivor_reached
end

--- Checks what the status of the warp access nodes should display as
---@param warp string
---@param entrance string
function check_warp(warp, entrance)
    local warp_setting = 1

    local has_warp = Tracker:FindObjectForCode(warp).Active or
                         (entrance == "Daemon" and not Tracker:FindObjectForCode("daemon_keys").Active and
                             Tracker:ProviderCountForCode("ripple9") ~= 0) or
                         (is_spinning_top(warp) and not Tracker:FindObjectForCode("spinning_top_keys").Active)
    local can_access = has_access(entrance)

    -- Green if gate active and has access to region
    if (warp_setting == 1 or warp_setting == 3) and has_warp and can_access then
        return AccessibilityLevel.Normal
    end

    -- Yellow if only the gate is active
    if warp_setting == 1 and has_warp then
        return AccessibilityLevel.SequenceBreak
    end

    -- Green if gate is active 
    if warp_setting == 2 and has_warp then
        return AccessibilityLevel.Normal
    end

    -- Yellow if can access the entrance
    if warp_setting == 3 and can_access then
        return AccessibilityLevel.SequenceBreak
    end

    return AccessibilityLevel.None
end

function is_spinning_top(warp)
    return contains({"Warp-Aether_Ridge-Torrid_Desert", "Warp-Badlands-Fractured_Gateways",
                     "Warp-Badlands-Torrid_Desert", "Warp-Cold_Storage-Fractured_Gateways",
                     "Warp-Fetid_Glen-Verdant_Waterways", "Warp-Heat_Ducts-Stormy_Coast",
                     "Warp-Heat_Ducts-Turbulent_Pump", "Warp-Shattered_Terrace-Ancient_Urban",
                     "Warp-Shattered_Terrace-Fetid_Glen", "Warp-Shattered_Terrace-Salination",
                     "Warp-Shattered_Terrace-Signal_Spires", "Warp-Signal_Spires-Stormy_Coast",
                     "Warp-Turbulent_Pump-Desolate_Tract"}, warp)
end

-- Defaults for testing
if DEBUG_MODE then
    if DEFAULT_SCUG ~= nil then
        Tracker:FindObjectForCode("scug").CurrentStage = CAMPAIGN_NUMBERS[DEFAULT_SCUG]
    end
    if SHELTER_SANITY ~= nil then
        Tracker:FindObjectForCode("sheltersanity").Active = SHELTER_SANITY
    end
    if FLOWER_SANITY ~= nil then
        Tracker:FindObjectForCode("flowerchecks").Active = FLOWER_SANITY
    end
    if FOOD_QUEST ~= nil then
        Tracker:FindObjectForCode("foodquest").Active = SHELTER_SANITY
    end
    if SUB_SANITY ~= nil then
        Tracker:FindObjectForCode("subsanity").CurrentStage = SUB_SANITY
    end
    if DEFAULT_MSC ~= nil then
        Tracker:FindObjectForCode("MSC").Active = DEFAULT_MSC
    end
    if DEFAULT_DEV_CHECKS ~= nil then
        Tracker:FindObjectForCode("devchecks").Active = DEFAULT_DEV_CHECKS
    end
    update_region_logic()
end
characterselect()
