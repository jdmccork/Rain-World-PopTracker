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
    local layoutBase = string.format("layouts/components/campaigns/%s", slugcat_name)

    Tracker:AddLayouts(string.format("%s/%s.jsonc", layoutBase, slugcat_name))

    if Tracker:FindObjectForCode("MSC").Active and scug <= 2 then
        Tracker:AddLayouts(string.format("%s/msc.jsonc", layoutBase, slugcat_name))
    end

    if metrovis() then
        Tracker:AddLayouts(string.format("%s/metro.jsonc", layoutBase))
    end

    if scug == 9 then
        Tracker:AddLayouts("layouts/components/campaign_tabs_watcher.jsonc")
        keychange()
    else
        Tracker:AddLayouts("layouts/components/campaign_tabs.jsonc")
    end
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

ScriptHost:AddWatchForCode('Key types updated', 'keys', keychange)
