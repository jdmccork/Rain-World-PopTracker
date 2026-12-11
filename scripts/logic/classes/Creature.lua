Creature = class()

local extremethreats = {
    "redlizard", "redcentipede", "kingvulture", "mirosbird", "rot", "leviathan", "aquapede", "spitterspider", "motherspider", "trainlizard"
}

--- func desc
---@param region string What region the creature is found in
---@param name string The name of the creature
---@param scugs table What scugs this creature spawns for
---@param mscScugs table Used for Monk, Survivor, and Hunter for differences between vanilla and MSC
---@param preCycleScugs table What scugs this creature spawns for during a precycle
---@param lineageScugs table What scugs this creature spawns for from a lineage den
function Creature:init(region, name, scugs, mscScugs, preCycleScugs, lineageScugs)
    self.name = name
    self.region = region
    self.scug = scugs
    self.mscScugs = mscScugs
    self.preCycleScugs = preCycleScugs
    self.lineageScugs = lineageScugs

    self.isExtremeThreat = contains(extremethreats, name)
end

function Creature:isEdible(scug)
    return contains(FOOD_TABLE[self.name], scug)
end