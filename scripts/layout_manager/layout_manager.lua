Tracker:AddLayouts("layouts/components/campaign_tabs.jsonc")

function CampaignChange()
    local scug = Tracker:FindObjectForCode("scug").CurrentStage

    local campagin_layout = {
        [0] = "layouts/components/campaigns/%smonk.jsonc",
        [1] = "layouts/components/campaigns/%ssurvivor.jsonc",
        [2] = "layouts/components/campaigns/%shunter.jsonc",
        [3] = "layouts/components/campaigns/gourmand.jsonc",
        [4] = "layouts/components/campaigns/artificer.jsonc",
        [5] = "layouts/components/campaigns/rivulet.jsonc",
        [6] = "layouts/components/campaigns/spearmaster.jsonc",
        [7] = "layouts/components/campaigns/saint.jsonc",
        [8] = "layouts/components/campaigns/inv.jsonc",
        [9] = "layouts/components/campaigns/watcher/watcher.jsonc"
    }

    if scug <= 2 then
        Tracker:AddLayouts(
            string.format(campagin_layout[scug], Tracker:FindObjectForCode("MSC").Active and "msc_" or ""))
    else
        Tracker:AddLayouts(campagin_layout[scug])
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
