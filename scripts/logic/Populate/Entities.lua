local all_objects = {}

function get_objects(scug, region, msc)
    if scug == "watcher" then
        return get_objects_watcher(region)
    end
    
    if next(all_objects) == nil then
        all_objects = TableConcat(create_objects(), all_objects)
    end
    
    local relevant_objects = {}
    for _, object in ipairs(all_objects) do
        if contains(object.scug, scug) and object.region == region and (msc or not object.requires_msc) then
            table.insert(relevant_objects, object)
        end
    end
    return relevant_objects
end

function create_objects()
    local all = {"monk", "survivor", "hunter", "gourmand", "arti", "spearmaster", "saint", "inv"}
    local flowers = {"monk", "survivor", "gourmand", "arti", "spearmaster", "saint", "inv"}
        
    return {
        Holdable:new("vegetarian", "Outskirts", "bluefruit", all),
        Holdable:new("vegetarian", "Outskirts", "popcorn", {"monk", "survivor"}),
        Holdable:new("edible", "Outskirts", "mushroom", all),
        Holdable:new("edible", "Outskirts", "karmaflower", flowers),
        Holdable:new("pickup", "Outskirts", "pearl", all),
        Holdable:new("pickup", "Outskirts", "batnip", all),
        Holdable:new("pickup", "Outskirts", "cherrybomb", all),
        Holdable:new("pickup", "Outskirts", "noodleflyegg", {"hunter", "gourmand", "arti", "spearmaster"}),
        Holdable:new("pickup", "Outskirts", "dandelionpeach", {"inv"}),
        Holdable:new("vegetarian", "Outskirts", "popcorn", all, true),

        Holdable:new("vegetarian", "Industrial_Complex", "bluefruit", all),
        Holdable:new("vegetarian", "Industrial_Complex", "bubblefruit", all),
        Holdable:new("vegetarian", "Industrial_Complex", "popcorn", all),
        Holdable:new("edible", "Industrial_Complex", "mushroom", all),
        Holdable:new("edible", "Industrial_Complex", "karmaflower", flowers),
        Holdable:new("pickup", "Industrial_Complex", "cherrybomb", all),
        Holdable:new("pickup", "Industrial_Complex", "batnip", all),
        Holdable:new("pickup", "Industrial_Complex", "pearl", all),
        Holdable:new("pickup", "Industrial_Complex", "beehive", {"survivor", "hunter", "gourmand", "arti", "riv", "spearmaster"}),
        Holdable:new("pickup", "Industrial_Complex", "noodleflyegg", all),

        Holdable:new("vegetarian", "Chimney_Canopy", "bluefruit", all),
        Holdable:new("edible", "Chimney_Canopy", "mushroom", all),
        Holdable:new("edible", "Chimney_Canopy", "karmaflower", flowers),
        Holdable:new("pickup", "Chimney_Canopy", "pearl", all),
        Holdable:new("pickup", "Chimney_Canopy", "cherrybomb", all),
        Holdable:new("pickup", "Chimney_Canopy", "batnip", all),

        Holdable:new("pickup", "Farm_Arrays", "cherrybomb", all),
        Holdable:new("pickup", "Farm_Arrays", "pearl", all),
        Holdable:new("vegetarian", "Farm_Arrays", "popcorn", all),
        Holdable:new("vegetarian", "Farm_Arrays", "bluefruit", all),
        Holdable:new("edible", "Farm_Arrays", "mushroom", all),
        Holdable:new("pickup", "Farm_Arrays", "noodleflyegg", all),
        Holdable:new("edible", "Farm_Arrays", "karmaflower", flowers),
        Holdable:new("pickup", "Farm_Arrays", "batnip", all),
        Holdable:new("pickup", "Farm_Arrays", "sporepuff", all),
        Holdable:new("pickup", "Farm_Arrays", "beehive", all),
        Holdable:new("vegetarian", "Farm_Arrays", "gooieduck", all, true),

        Holdable:new("vegetarian", "Subterranean", "bluefruit", all),
        Holdable:new("edible", "Subterranean", "mushroom", all),
        Holdable:new("pickup", "Subterranean", "cherrybomb", all),
        Holdable:new("vegetarian", "Subterranean", "bubblefruit", all),
        Holdable:new("pickup", "Subterranean", "flashbang", all),
        Holdable:new("pickup", "Subterranean", "pearl", all),
        Holdable:new("vegetarian", "Subterranean", "popcorn", all),
        Holdable:new("edible", "Subterranean", "karmaflower", flowers),
        Holdable:new("vegetarian", "Subterranean", "gooieduck", all, true),

        Holdable:new("edible", "Outer_Expanse", "mushroom", all, true),
        Holdable:new("vegetarian", "Outer_Expanse", "gooieduck", all, true),
        Holdable:new("vegetarian", "Outer_Expanse", "bluefruit", all, true),
        Holdable:new("pickup", "Outer_Expanse", "batnip", all, true),
        Holdable:new("vegetarian", "Outer_Expanse", "popcorn", all, true),
        Holdable:new("pickup", "Outer_Expanse", "cherrybomb", all, true),
        Holdable:new("edible", "Outer_Expanse", "karmaflower", flowers, true),
        
        Holdable:new("vegetarian", "Drainage_System", "bubblefruit", all),
        Holdable:new("edible", "Drainage_System", "mushroom", all),
        Holdable:new("vegetarian", "Drainage_System", "bluefruit", all),
        Holdable:new("vegetarian", "Drainage_System", "lilypuck", all, true),
        Holdable:new("edible", "Drainage_System", "karmaflower", flowers),
        Holdable:new("pickup", "Drainage_System", "pearl", all),
        Holdable:new("pickup", "Drainage_System", "bubbleweed", {"monk", "survivor", "gourmand", "inv"}),
        
        Holdable:new("vegetarian", "Garbage_Wastes", "bubblefruit", all),
        Holdable:new("pickup", "Garbage_Wastes", "cherrybomb", all),
        Holdable:new("vegetarian", "Garbage_Wastes", "bluefruit", all),
        Holdable:new("vegetarian", "Garbage_Wastes", "popcorn", all),
        Holdable:new("pickup", "Garbage_Wastes", "beehive", all),
        Holdable:new("edible", "Garbage_Wastes", "mushroom", all),
        Holdable:new("pickup", "Garbage_Wastes", "batnip", all),
        Holdable:new("edible", "Garbage_Wastes", "karmaflower", flowers),
        Holdable:new("pickup", "Garbage_Wastes", "pearl", all),

        Holdable:new("vegetarian", "Shaded_Citadel_Dark", "bluefruit", all),
        Holdable:new("vegetarian", "Shaded_Citadel_Dark", "bubblefruit", {"monk", "survivor", "hunter", "gourmand", "arti", "spearmaster", "inv"}),
        Holdable:new("vegetarian", "Shaded_Citadel_Dark", "slimemold", all),
        Holdable:new("edible", "Shaded_Citadel_Dark", "mushroom", {"monk", "survivor", "hunter", "gourmand", "arti", "spearmaster", "inv"}),
        Holdable:new("pickup", "Shaded_Citadel_Dark", "flashbang", all),
        Holdable:new("edible", "Shaded_Citadel_Dark", "karmaflower", flowers),
        Holdable:new("pickup", "Shaded_Citadel_Dark", "pearl", all),
        Holdable:new("vegetarian", "Shaded_Citadel_Dark", "lilypuck", {"monk", "survivor", "riv", "inv"}, true),

        Holdable:new("vegetarian", "Underhang", "bluefruit", all),
        Holdable:new("vegetarian", "Underhang", "slimemold", all),
        Holdable:new("edible", "Underhang", "mushroom", all),
        
        Holdable:new("vegetarian", "The_Leg", "bluefruit", all),
        Holdable:new("pickup", "The_Leg", "cherrybomb", all),
        Holdable:new("edible", "The_Leg", "karmaflower", flowers),

        Holdable:new("vegetarian", "The_Wall", "bluefruit", all),
        Holdable:new("pickup", "The_Wall", "pearl", all),
        Holdable:new("vegetarian", "The_Wall", "popcorn", {"inv"}),
        
        Holdable:new("vegetarian", "Memory_Conflux", "neuronfly", all),
        Holdable:new("vegetarian", "Access_Tunnel", "popcorn", all),
        Holdable:new("pickup", "Puppet_Chamber", "pearl", all),
        
        Holdable:new("vegetarian", "Pipeyard", "popcorn", all),
        Holdable:new("pickup", "Pipeyard", "cherrybomb", all),
        Holdable:new("vegetarian", "Pipeyard", "bluefruit", all),
        Holdable:new("vegetarian", "Pipeyard", "bubblefruit", all),
        Holdable:new("pickup", "Pipeyard", "batnip", all),
        Holdable:new("vegetarian", "Pipeyard", "lilypuck", all),
        Holdable:new("pickup", "Pipeyard", "pearl", all),
        
        Holdable:new("pickup", "Sky_Islands", "cherrybomb", all),
        Holdable:new("vegetarian", "Sky_Islands", "popcorn", all),
        Holdable:new("vegetarian", "Sky_Islands", "bluefruit", all),
        Holdable:new("edible", "Sky_Islands", "mushroom", all),
        Holdable:new("pickup", "Sky_Islands", "noodleflyegg", all),
        Holdable:new("edible", "Sky_Islands", "karmaflower", flowers),
        Holdable:new("pickup", "Sky_Islands", "batnip", all),
        Holdable:new("vegetarian", "Sky_Islands", "dandelionpeach", all, true),
        Holdable:new("vegetarian", "Sky_Islands", "slimemold", {"inv"}, true),
        Holdable:new("pickup", "Sky_Islands", "pearl", all),
        
        Holdable:new("vegetarian", "Shoreline", "bluefruit", all),
        Holdable:new("vegetarian", "Shoreline", "popcorn", all),
        Holdable:new("pickup", "Shoreline", "pearl", all),

        Holdable:new("vegetarian", "Shore", "bubblefruit", all),
        Holdable:new("pickup", "Shore", "cherrybomb", {"monk", "survivor", "hunter", "gourmand", "saint", "inv"}),
        Holdable:new("pickup", "Shore", "bubbleweed", all),
        Holdable:new("edible", "Shore", "karmaflower", flowers),
        Holdable:new("vegetarian", "Shore", "glowweed", {"monk", "survivor", "hunter", "gourmand", "saint", "inv"}, true),
        Holdable:new("vegetarian", "Shore", "slimemold", {"saint"}),
        Holdable:new("vegetarian", "Shore", "neuronfly", {"monk", "survivor", "hunter", "gourmand", "saint", "inv"}), -- TODO: Will need special logic

        Holdable:new("vegetarian", "Metropolis", "bluefruit", all),
        Holdable:new("vegetarian", "Metropolis", "popcorn", all),
        Holdable:new("pickup", "Metropolis", "lantern", all),
        Holdable:new("edible", "Metropolis", "karmaflower", flowers),
        Holdable:new("vegetarian", "Metropolis", "neuronfly", all),
        Holdable:new("pickup", "Metropolis", "pearl", all),
        
        Holdable:new("vegetarian", "Submerged_Superstructure", "bluefruit", all),
        Holdable:new("vegetarian", "Submerged_Superstructure", "bubblefruit", all),
        Holdable:new("pickup", "Submerged_Superstructure", "bubbleweed", all),
        Holdable:new("vegetarian", "Submerged_Superstructure", "glowweed", all),
        Holdable:new("pickup", "Submerged_Superstructure", "pearl", all),

        Holdable:new("vegetarian", "Looks_to_the_Moon", "bluefruit", all),
        Holdable:new("vegetarian", "Looks_to_the_Moon", "slimemold", all),
        Holdable:new("vegetarian", "Looks_to_the_Moon", "neuronfly", all),
        Holdable:new("pickup", "Looks_to_the_Moon", "pearl", all),
        
        Holdable:new("vegetarian", "Rubicon", "bluefruit", all),
        Holdable:new("vegetarian", "Rubicon", "popcorn", all),
        Holdable:new("vegetarian", "Rubicon", "dandelionpeach", all)
    }

end