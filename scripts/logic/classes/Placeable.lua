Placeable = class()

function Placeable:init(region, name, scugs)
    self.name = name
    self.region = region
    self.scug = {}
    for _, scug in ipairs(scugs) do
        self.scug[scug] = true
    end
    self.preCycleScugs = {}
    self.lineageScugs = {}

    self.isExtremeThreat = false
end

function Placeable:isEdible(scug)
    -- Special logic for Hunter who cannot eat Moon's neurons unless she has been revived
    if scug == "hunter" and self.name == "neuronfly" and self.region == "shore" and
        not Tracker:FindObjectForCode("key").active then
        return false
    end
    return contains(FOOD_TABLE[self.name], scug)
end
