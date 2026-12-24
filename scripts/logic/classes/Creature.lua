Creature = class()

local extremethreats = {"redlizard", "redcentipede", "kingvulture", "mirosbird", "rot", "leviathan", "aquapede",
                        "spitterspider", "motherspider", "trainlizard"}

--- func desc
---@param region string What region the creature is found in
---@param name string The name of the creature
---@param scugs table What scugs this creature spawns for
---@param preCycleScugs table What scugs this creature spawns for during a precycle
---@param lineageScugs table What scugs this creature spawns for from a lineage den
function Creature:init(region, name, scugs, preCycleScugs, lineageScugs)
    self.name = name
    self.region = region
    self.scug = {}
    for _, scug in ipairs(scugs) do
        self.scug[scug] = true
    end
    self.preCycleScugs = {}
    for _, scug in ipairs(preCycleScugs) do
        self.preCycleScugs[scug] = true
    end
    self.lineageScugs = {}
    for _, scug in ipairs(lineageScugs) do
        self.lineageScugs[scug] = true
    end

    self.isExtremeThreat = contains(extremethreats, name)
end

function Creature:isEdible(scug)
    return contains(FOOD_TABLE[self.name], scug)
end
