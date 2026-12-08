Holdable = class()

function Holdable:init(type, region, name, scugs, msc)
    self.type = type
    self.name = name
    self.region = region
    self.scug = scugs or {"monk", "survivor", "hunter", "gourmand", "arti", "spearmaster", "saint", "inv"}
    self.requires_msc = msc or false
end
