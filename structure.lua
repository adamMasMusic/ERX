repeat task.wait() until _G.Tabs and _G.WindUI

local ERXTabs = _G.Tabs

repeat task.wait() until ERXTabs.Main.Elements[15]
repeat task.wait() until ERXTabs.Trolling.Elements[15]
repeat task.wait() until ERXTabs.Settings.Elements[10]

local structure = {}

for tab, tabData in ERXTabs do
    local name = tabData.Title:lower():gsub(" ","")
    structure[name] = {Tab = tabData}
    for _, element in tabData.Elements or {} do
        if not element.Title then continue end
        local elementName = element.Title:gsub(" ",""):gsub("👑", ""):gsub("/", ""):gsub("$", "")
        if element.__type ~= "Section" and element.__type ~= "Space" and element.__type ~= "Keybind" and element.__type ~= "Tab" then
            structure[name][elementName] = element
        end
        if element.__type == "Toggle" or element.__type == "Slider" or element.__type == "Input" then
            structure[name][elementName .. "__Set"] = function(value: boolean)
                element:Set(value)
            end
        end
        if element.__type == "Button" then
            structure[name][elementName .. "__Run"] = function()
                return element.Callback()
            end
        end
    end
end

table.freeze(structure)
_G.ERXStructure = structure