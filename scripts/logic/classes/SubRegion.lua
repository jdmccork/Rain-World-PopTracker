SubRegion = class()

--- Creates the SubRegion node. This holds the paths that can be traveled along to reach another node.
---@param name string : The name of the subregion
---@param movement table : A list of all movements
---@param parent table : The list of region names this subregion belongs to
---@param isdark boolean : If the region requires glow to navigate
---@param isperma boolean : If the region is always available
function SubRegion:init(name, movement, parents, isdark, isperma)
    self.movement = {}
    self.name = name
    self.parents = parents or {}
    self.isdark = isdark or false
    self.isperma = isperma or false

    self.connected_regions = {}
    self.access = 0

    for _, move in pairs(movement or {}) do
        if move.region1 == name then
            table.insert(self.movement, move)
            table.insert(self.connected_regions, move.region2)
        elseif move.region2 == name then
            table.insert(self.movement, move)
            table.insert(self.connected_regions, move.region1)
        end
    end
end

-- Gets the current access level of a region. 0 = No access, 1 = Out of Logic access, 2 = Full access
function SubRegion:get_access()
    return self.access --Tracker:FindObjectForCode(string.format("%s", self.name)).CurrentStage
end

-- Upgrade the interal access a region has.
function SubRegion:upgrade_access(access)
    self.access = math.max(access, self.access)
end

-- Update the item which stores the access a region has.
function SubRegion:update_access(access)
    if Tracker:FindObjectForCode(string.format("%s", self.name)).CurrentStage ~= self:get_access() then
        Tracker:FindObjectForCode(string.format("%s", self.name)).CurrentStage = access
    end
end

function SubRegion:reset_region()
    if self.isperma then
        self:set_spawn()
        return 3
    end
    if Tracker:FindObjectForCode(string.format("%s", self.name)).CurrentStage ~= 3 then
        self.access = 0
    else
        self.access = 3
    end
    return self.access
end

function SubRegion:set_spawn()
    self.access = 3
    if Tracker:FindObjectForCode(string.format("%s", self.name)).CurrentStage == 3 then
        return
    end
    Tracker:FindObjectForCode(string.format("%s", self.name)).CurrentStage = 3
    for _, parent in pairs(self.parents) do
        Tracker:FindObjectForCode(string.format("%s", parent)).CurrentStage = 3
    end
end

function SubRegion:get_applicable_movement()
    local result = {}
    for _, move in ipairs(self.movement) do
        if move:is_applicable(self.name) then
            table.insert(result, move)
        end
    end
    return result
end