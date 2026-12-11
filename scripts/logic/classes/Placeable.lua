Placeable = class()

function Placeable:init(type, region, name, scugs, msc)
    self.type = type
    self.name = name
    self.region = region
    self.scug = scugs or {"monk", "survivor", "hunter", "gourmand", "arti", "spearmaster", "saint", "inv"}
    self.requires_msc = msc or false

    self.preCycleScugs = {}
    self.lineageScugs = {}

    self.isExtremeThreat = false
end

function Placeable:isEdible(scug)
    return contains(FOOD_TABLE[self.name], scug)
end