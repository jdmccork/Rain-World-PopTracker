Tracker:AddLayouts("layouts/components/campaign_tabs.jsonc")

function CampaignChange()
    local scug = Tracker:FindObjectForCode("scug").CurrentStage

    local campagin_layout = {
        [0] = "monk",
        [1] = "survivor",
        [2] = "hunter",
        [3] = "gourmand",
        [4] = "artificer",
        [5] = "rivulet",
        [6] = "spearmaster",
        [7] = "saint",
        [8] = "inv",
        [9] = "watcher"
    }

    local slugcat_name = campagin_layout[scug]

    Tracker:AddLayouts(string.format("layouts/components/campaigns/%s/%s.jsonc", slugcat_name, slugcat_name))
    Tracker:AddMaps(string.format("maps/campaigns/%s/%s.jsonc", slugcat_name, slugcat_name))

    local layout_file = ""

    if outervis() then
        layout_file = string.format("%s_%s", layout_file, "outer")
    end

    if metrovis() then
        layout_file = string.format("%s_%s", layout_file, "metro")
    end

    if submergedvis() then
        layout_file = string.format("%s_%s", layout_file, "sub")
    end

    if lttmvis() then
        layout_file = string.format("%s_%s", layout_file, "lttm")
    end

    -- if Tracker:FindObjectForCode("MSC").Active and scug <= 2 then
    --     Tracker:AddLayouts(string.format("layouts/components/campaigns/%s/%s_MSC.jsonc", slugcat_name, slugcat_name))
    -- end

    if Tracker:FindObjectForCode("MSC").Active and scug <= 2 then
        Tracker:AddMaps(string.format("maps/campaigns/%s/%s_MSC.jsonc", slugcat_name, slugcat_name))
    end

    if slugcat_name == "watcher" then
        layout_file = string.format("%s_%s", "watcher", layout_file)
        Tracker:AddLayouts("layouts/components/campaign_tabs_watcher.jsonc")
        Tracker:AddMaps("maps/Summary_watcher.jsonc")
        keychange()
        return
    end

    if slugcat_name == "spearmaster" or slugcat_name == "artificer" then
        layout_file = string.format("_%s%s", "past", layout_file)
    elseif slugcat_name == "rivulet" or slugcat_name == "saint" then
        layout_file = string.format("_%s%s", slugcat_name, layout_file)
    elseif layout_file == "" and Tracker:FindObjectForCode("MSC").Active then
        layout_file = "_MSC"
    end
    Tracker:AddLayouts("layouts/components/campaign_tabs.jsonc")
    Tracker:AddMaps(string.format("maps/summary/Summary%s.jsonc", layout_file))
end

function keychange()
    if Tracker:FindObjectForCode("scug").CurrentStage ~= 9 then
        return
    end
    if Tracker:FindObjectForCode("spinning_top_keys").Active and Tracker:FindObjectForCode("daemon_keys").Active then
        Tracker:AddLayouts("layouts/components/campaigns/watcher/warps_all.jsonc")
    elseif Tracker:FindObjectForCode("spinning_top_keys").Active then
        Tracker:AddLayouts("layouts/components/campaigns/watcher/warps_spinning_top.jsonc")
    elseif Tracker:FindObjectForCode("daemon_keys").Active then
        Tracker:AddLayouts("layouts/components/campaigns/watcher/warps_daemon.jsonc")
    else
        Tracker:AddLayouts("layouts/components/campaigns/watcher/warps_base.jsonc")
    end
end

CampaignChange()
keychange()

ScriptHost:AddWatchForCode('campaignchange_scug', 'scug', CampaignChange)
ScriptHost:AddWatchForCode('campaignchange_MSC', 'MSC', CampaignChange)
ScriptHost:AddWatchForCode('Visibility of regions updated', 'map_logic', CampaignChange)

ScriptHost:AddWatchForCode('Key types updated', 'keys', keychange)
