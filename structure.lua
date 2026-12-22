repeat task.wait() until _G.Tabs and _G.WindUI

local ERXTabs = _G.Tabs

local structure = {}

for tab, tabData in ERXTabs do
    local name = tabData.Title:lower()
    structure[name] = {Tab = tab}
    for _, element in tabData.Elements or {} do
        if element.__type ~= "Section" and element.__type ~= "Space" and element.__type ~= "Keybind" and element.__type ~= "Tab" then
            structure[name][element.Title:gsub(" ",""):gsub("👑", "")] = element
        end
    end
end

table.freeze(structure)
_G.ERXStructure = structure
