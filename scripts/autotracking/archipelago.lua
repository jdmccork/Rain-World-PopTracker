-- this is an example/default implementation for AP autotracking
-- it will use the mappings defined in item_mapping.lua and location_mapping.lua to track items and locations via their ids
-- it will also keep track of the current index of on_item messages in CUR_INDEX
-- addition it will keep track of what items are local items and which one are remote using the globals LOCAL_ITEMS and GLOBAL_ITEMS
-- this is useful since remote items will not reset but local items might
-- if you run into issues when touching A LOT of items/locations here, see the comment about Tracker.AllowDeferredLogicUpdate in autotracking.lua
ScriptHost:LoadScript("scripts/autotracking/item_mapping.lua")
ScriptHost:LoadScript("scripts/autotracking/location_mapping.lua")

CUR_INDEX = -1
LOCAL_ITEMS = {}
GLOBAL_ITEMS = {}

aplogicdebug = true

function apprint(...)
    if aplogicdebug then
        print(...)
    end
end

-- resets an item to its initial state
function resetItem(item_code, item_type)
    local obj = Tracker:FindObjectForCode(item_code)
    if obj then
        item_type = item_type or obj.Type
        if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            apprint(string.format("resetItem: resetting item %s of type %s", item_code, item_type))
        end
        if item_type == "toggle" or item_type == "toggle_badged" then
            obj.Active = false
        elseif item_type == "progressive" or item_type == "progressive_toggle" then
            obj.CurrentStage = 0
            obj.Active = false
        elseif item_type == "consumable" then
            obj.AcquiredCount = 0
        elseif item_type == "custom" then
            -- your code for your custom lua items goes here
        elseif item_type == "static" and AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            apprint(string.format("resetItem: tried to reset static item %s", item_code))
        elseif item_type == "composite_toggle" and AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            apprint(string.format(
                "resetItem: tried to reset composite_toggle item %s but composite_toggle cannot be accessed via lua." ..
                    "Please use the respective left/right toggle item codes instead.", item_code))
        elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            apprint(string.format("resetItem: unknown item type %s for code %s", item_type, item_code))
        end
    elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
        apprint(string.format("resetItem: could not find item object for code %s", item_code))
    end
end

-- advances the state of an item
function incrementItem(item_code, item_type, multiplier)
    local obj = Tracker:FindObjectForCode(item_code)
    if obj then
        item_type = item_type or obj.Type
        if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            apprint(string.format("incrementItem: code: %s, type %s", item_code, item_type))
        end
        if item_type == "toggle" or item_type == "toggle_badged" then
            obj.Active = true
        elseif item_type == "progressive" or item_type == "progressive_toggle" then
            if obj.Active then
                obj.CurrentStage = obj.CurrentStage + 1
            else
                obj.Active = true
            end
        elseif item_type == "consumable" then
            obj.AcquiredCount = obj.AcquiredCount + obj.Increment * multiplier
        elseif item_type == "custom" then
            -- your code for your custom lua items goes here
        elseif item_type == "static" and AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            apprint(string.format("incrementItem: tried to increment static item %s", item_code))
        elseif item_type == "composite_toggle" and AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            apprint(string.format(
                "incrementItem: tried to increment composite_toggle item %s but composite_toggle cannot be access via lua." ..
                    "Please use the respective left/right toggle item codes instead.", item_code))
        elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            apprint(string.format("incrementItem: unknown item type %s for code %s", item_type, item_code))
        end
    elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
        apprint(string.format("incrementItem: could not find object for code %s", item_code))
    end
end

-- apply everything needed from slot_data, called from onClear
function apply_slot_data(slot_data)
    -- TODO: Remove old version once 1.7 has been out for long enough
    Tracker:FindObjectForCode("flowerchecks").Active = slot_data["checks_flowersanity"] == 1 or
                                                           slot_data["checks_flowers"] == 1
    Tracker:FindObjectForCode("devchecks").Active = slot_data["checks_devtokens"] == 1
    Tracker:FindObjectForCode("gatelogic").CurrentStage = slot_data["which_gate_behavior"]

    CURRENT_CAMPAIGN = CAMPAIGN_ARCHIPELAGO[slot_data["which_campaign"]]

    local vanillagame = nil
    local vanillaneeded = nil
    if CURRENT_CAMPAIGN <= 2 then
        if slot_data["is_msc_enabled"] == 0 then
            vanillagame = true
        end
        vanillaneeded = true
    end
    if vanillaneeded then
        if vanillagame then
            CAMPAIGN_NAMING[CURRENT_CAMPAIGN] = string.format("Vanilla %s", CAMPAIGN_NAMING[CURRENT_CAMPAIGN])
        else
            CAMPAIGN_NAMING[CURRENT_CAMPAIGN] = string.format("MSC %s", CAMPAIGN_NAMING[CURRENT_CAMPAIGN])
        end
    end

    if slot_data["is_msc_enabled"] == 1 then
        Tracker:FindObjectForCode("MSC").Active = true
        Tracker:FindObjectForCode("vanilla").Active = false
        dlcplaceholder = true
    elseif slot_data["is_msc_enabled"] == 0 then
        Tracker:FindObjectForCode("vanilla").Active = true
        Tracker:FindObjectForCode("MSC").Active = false
        dlcplaceholder = false
    end

    Tracker:FindObjectForCode("Watcher_DLC").Active = slot_data["is_watcher_enabled"] == 1
    Tracker:FindObjectForCode("passage_progress").CurrentStage = slot_data["passage_progress_without_survivor"]
    -- TODO: Remove once 1.7 has been out for long enough
    Tracker:FindObjectForCode("sheltersanity").Active = slot_data["checks_shelters"] == 1 or
                                                            slot_data["checks_sheltersanity"] == 1
    Tracker:FindObjectForCode("glow-option").Active = slot_data["difficulty_glow"] == 0

    Tracker:FindObjectForCode("scug").CurrentStage = CURRENT_CAMPAIGN

    local spawn = SPAWN_TABLE[string.upper(slot_data["starting_room"])]
    if not spawn then
        apprint("Default spawn")
        spawn = get_default_spawn(CURRENT_CAMPAIGN)
    end

    local name = SPAWN_NAMING[spawn] or 'Unknown'

    apprint(string.format("%s is the starting region", spawn))
    apprint(string.format("%s is the full name of starting region", name))
    Tracker:FindObjectForCode(string.format("%s_spawn_region", spawn)).Active = true
    Tracker:FindObjectForCode(string.format("%s", spawn)).CurrentStage = 3
    if CURRENT_CAMPAIGN == 7 and SAINT_TABLE[name] then
        Tracker:UiHint("ActivateTab", SAINT_TABLE[name] or 'Unknown')
    elseif CURRENT_CAMPAIGN == 8 and INV_TABLE[name] then
        Tracker:UiHint("ActivateTab", INV_TABLE[name] or 'Unknown')
    else
        Tracker:UiHint("ActivateTab", name)
    end

    Tracker:FindObjectForCode("nomad_difficulty").AcquiredCount = slot_data["difficulty_nomad"] or 0
    Tracker:FindObjectForCode("monk_difficulty").AcquiredCount = slot_data["difficulty_monk"] or 0
    Tracker:FindObjectForCode("hunter_difficulty").AcquiredCount = slot_data["difficulty_hunter"] or 0
    Tracker:FindObjectForCode("outlaw_difficulty").AcquiredCount = slot_data["difficulty_outlaw"] or 0
    Tracker:FindObjectForCode("chieftain_difficulty").Active = slot_data["difficulty_chieftain"] or 0
    Tracker:FindObjectForCode("echo_difficulty").Active = slot_data["difficulty_echo_low_karma"] or 0
    Tracker:FindObjectForCode("difficulty_submerged").CurrentStage = slot_data["difficulty_submerged"] or 0

    local perks = {}
    for _, perk in ipairs(slot_data["expedition_perks"] or {}) do
        if perk == "Aquatic Perk" then
            Tracker:FindObjectForCode("aquatic-perk-option").Active = true
        end
        perks[perk] = true -- TODO: create items for the perks and the perk settings
    end

    Tracker:FindObjectForCode("extreme_threats").Active = slot_data["difficulty_extreme_threats"] == 1
    Tracker:FindObjectForCode("subsanity").CurrentStage = slot_data["checks_submerged"] or 0

    if slot_data["checks_foodquest"] == 2 then
        Tracker:FindObjectForCode("foodquest").CurrentStage = 1
    elseif slot_data["checks_foodquest"] == 1 then
        Tracker:FindObjectForCode("foodquest").CurrentStage = 2
    else
        Tracker:FindObjectForCode("foodquest").CurrentStage = 0
    end
    Tracker:FindObjectForCode("foodquest_expanded").Active = slot_data["checks_foodquest_expanded"] == 1

    -- Watcher Specific settings
    Tracker:FindObjectForCode("spinning_top_keys").Active = slot_data["spinning_top_keys"] == 1
    Tracker:FindObjectForCode("daemon_keys").Active = slot_data["daemon_keys"] == 1

    Tracker:FindObjectForCode("ripplespace_requirement").AcquiredCount = slot_data["logic_ripplespace_min_req"]
    Tracker:FindObjectForCode("rotsanity").CurrentStage = slot_data["checks_spread_rot"]
    Tracker:FindObjectForCode("weaversanity").CurrentStage = slot_data["checks_weaver_encounters"]
    Tracker:FindObjectForCode("weaver_items").CurrentStage = slot_data["randomize_weaver"]
    Tracker:FindObjectForCode("rot_logic").CurrentStage = slot_data["logic_rotted_generation"]

    -- TODO: randomize_passage_tokens
    -- TODO: artificer_scavenger_karma

end

-- called right after an AP slot is connected
function onClear(slot_data)
    -- use bulk update to pause logic updates until we are done resetting all items/locations
    -- slot_name = string.format("RW_%s_room", Archipelago:GetPlayerAlias(Archipelago.PlayerNumber))
    Tracker.BulkUpdate = true
    CONNECTION_STATUS = true
    if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
        apprint(string.format("called onClear, slot_data:\n%s", dump_table(slot_data)))
    end
    CUR_INDEX = -1
    -- reset locations
    for _, mapping_entry in pairs(LOCATION_MAPPING) do
        for _, location_table in ipairs(mapping_entry) do
            for _, location_code in ipairs(mapping_entry) do
                if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
                    apprint(string.format("onClear: clearing location %s", location_code))
                end
                if location_code:sub(1, 1) == "@" then
                    local obj = Tracker:FindObjectForCode(location_code)
                    if obj then
                        obj.AvailableChestCount = obj.ChestCount
                    elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
                        apprint(string.format("onClear: could not find location object for code %s", location_code))
                    end
                else
                    -- reset hosted item
                    local item_type = location_table[2]
                    resetItem(location_code, item_type)
                end
            end
        end
    end
    -- reset items
    for _, item_table in pairs(ITEM_MAPPING) do
        local item_code = item_table[1]
        local item_type = item_table[2]
        if item_code then
            resetItem(item_code, item_type)
            apprint(string.format("onClear: clearing item %s", item_code))
        elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            apprint(string.format("onClear: skipping item_table with no item_code: %s", item_table))
        end
    end
    for _, dummy_table in pairs(DUMMYITEMS) do
        local dummy_code = dummy_table[1]
        local dummy_type = dummy_table[2]
        if dummy_code then
            resetItem(dummy_code, dummy_type)
            apprint(string.format("onClear: clearing dummy item %s", dummy_code))
        elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            apprint(string.format("onClear: skipping dummy_table with no dummy_code: %s", dummy_table))
        end
    end
    apply_slot_data(slot_data)
    LOCAL_ITEMS = {}
    GLOBAL_ITEMS = {}

    Tracker.BulkUpdate = false
    CONNECTION_STATUS = false

    apprint(dump_table(slot_data))
end

-- called when an item gets collected
function onItem(index, item_id, item_name, player_number)
    if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
        apprint(string.format("called onItem: %s, %s, %s, from slot %s, %s", index, item_id, item_name, player_number,
            CUR_INDEX))
    end
    if not AUTOTRACKER_ENABLE_ITEM_TRACKING then
        return
    end
    if index <= CUR_INDEX then
        return
    end
    local is_local = player_number == Archipelago.PlayerNumber
    CUR_INDEX = index;
    local item_table = ITEM_MAPPING[item_name]
    if not item_table then
        if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            apprint(string.format("onItem: could not find item mapping for name %s", item_name))
        end
        return
    else
        local item_code = item_table[1]
        local item_type = item_table[2]
        local multiplier = item_table[3] or 1
        if item_code == "unknown" then
            apprint(string.format("onItem: Unknown item %s requires mapping", item_name))
        elseif item_code then
            incrementItem(item_code, item_type, multiplier)
            -- keep track which items we touch are local and which are global
            if is_local then
                if LOCAL_ITEMS[item_code] then
                    LOCAL_ITEMS[item_code] = LOCAL_ITEMS[item_code] + 1
                else
                    LOCAL_ITEMS[item_code] = 1
                end
            else
                if GLOBAL_ITEMS[item_code] then
                    GLOBAL_ITEMS[item_code] = GLOBAL_ITEMS[item_code] + 1
                else
                    GLOBAL_ITEMS[item_code] = 1
                end
            end
        elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            apprint(string.format("onItem: skipping empty item_table"))
        end
    end
    if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
        apprint(string.format("local items: %s", dump_table(LOCAL_ITEMS)))
        apprint(string.format("global items: %s", dump_table(GLOBAL_ITEMS)))
    end
    -- track local items via snes interface
    if PopVersion < "0.20.1" or AutoTracker:GetConnectionState("SNES") == 3 then
        -- add snes interface functions for local item tracking here
    end
end

-- called when a location gets cleared
function onLocation(location_id, location_name)
    if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
        apprint(string.format("called onLocation: %s, %s", location_id, location_name))
    end
    if not AUTOTRACKER_ENABLE_LOCATION_TRACKING then
        return
    end
    local mapping_entry = LOCATION_MAPPING[location_name]
    if not mapping_entry then
        if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            apprint(string.format("onLocation: could not find location mapping for name %s", location_name))
        end
        return
    end
    for _, location_table in pairs(mapping_entry) do
        for _, location_code in pairs(mapping_entry) do
            local obj = Tracker:FindObjectForCode(location_code)
            if obj then
                if location_code:sub(1, 1) == "@" then
                    obj.AvailableChestCount = obj.AvailableChestCount - 1
                else
                    -- increment hosted item
                    local item_type = location_table[2]
                    incrementItem(location_code, item_type)
                end
            elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
                apprint(string.format("onLocation: could not find object for code %s", location_code))
            end
        end
    end
end

-- called when a locations is scouted
function onScout(location_id, location_name, item_id, item_name, item_player)
    if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
        apprint(string.format("called onScout: %s, %s, %s, %s, %s", location_id, location_name, item_id, item_name,
            item_player))
    end
    -- not implemented yet :(
end

-- called when a bounce message is received
function onBounce(json)
    apprint(string.format("called onBounce: %s", dump_table(json)))
    local roomid = nil
    local player_number = Archipelago.PlayerNumber
    if json.data == nil then
        apprint("Invalid bounce for AutoTabbing")
        return
    end
    for i, slot_number in next, json.slots do
        local name, room = next(json.data)
        if slot_number == player_number then
            roomid = room
            break
        end
    end

    if not Tracker:FindObjectForCode("autotab").Active or roomid == nil then
        apprint("Bounce for a different slot")
        return
    end

    if string.match(roomid, "GATE_") then
        apprint("Bounce sent from a gate")
        return
    end

    CURRENT_REGION = string.lower(string.match(roomid, "(.*)_"))
    apprint(string.format(CURRENT_REGION))
    if CAMPAIGN_NAMING[CURRENT_CAMPAIGN] == "Saint" and SAINT_TABLE[TABS_MAPPING[CURRENT_REGION]] ~= nil then
        roomid = string.format(SAINT_TABLE[TABS_MAPPING[CURRENT_REGION]])
    elseif CAMPAIGN_NAMING[CURRENT_CAMPAIGN] == "Inv" and INV_TABLE[TABS_MAPPING[CURRENT_REGION]] ~= nil then
        roomid = string.format(INV_TABLE[TABS_MAPPING[CURRENT_REGION]])
    else
        roomid = string.format(TABS_MAPPING[CURRENT_REGION])
    end
    Tracker:UiHint("ActivateTab", "Regions")
    Tracker:UiHint("ActivateTab", roomid)
end

-- add AP callbacks
-- un-/comment as needed
Archipelago:AddClearHandler("clear handler", onClear)
if AUTOTRACKER_ENABLE_ITEM_TRACKING then
    Archipelago:AddItemHandler("item handler", onItem)
end
if AUTOTRACKER_ENABLE_LOCATION_TRACKING then
    Archipelago:AddLocationHandler("location handler", onLocation)
end
-- Archipelago:AddScoutHandler("scout handler", onScout)
Archipelago:AddBouncedHandler("bounce handler", onBounce)
