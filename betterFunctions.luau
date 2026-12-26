repeat task.wait() until _G.WindUI

local ReplicatedStorage = cloneref(game:GetService("ReplicatedStorage"))
local Players = cloneref(game:GetService("Players"))

local PrivateServers = ReplicatedStorage:WaitForChild("PrivateServers")

local lp = Players.LocalPlayer

local WindUI = _G.WindUI

local remotes = {}
local network = nil
repeat
    network = filtergc("table", { Keys = { "Fire", "Invoke", "_Init", "getRemote" } }, true)
    task.wait(1)
until network

local scriptEnv, CGAEnv = getfenv(1), getsenv(lp.PlayerScripts:WaitForChild("Client Game Analytics"))
local safeGetRemote = newcclosure(function(remote)
    if remotes[remote] then return remotes[remote] end

    for i = 0, 30 do pcall(setfenv, i, CGAEnv) end

    local realRemote = coroutine.wrap(network.getRemote)(remote)

    for i = 0, 30 do pcall(setfenv, i, scriptEnv) end

    remotes[remote] = realRemote
    return realRemote
end)

for _, remote in { "TeamChange", "EquipGun", "BuyGear", "BuyAmmo", "VehicleSit" } do
    safeGetRemote(remote)
end

local betterFunctions = {}

function betterFunctions.notify(title: string, text: string, time: number?)
    WindUI:Notify({
        Title = title or "QoL",
        Content = text or "",
        Duration = time or 3
    })
end

function betterFunctions.getChar(player: Player?): Model?
    if player then
        return player.Character
    else
        return lp.Character
    end
end

function betterFunctions.getPlayerCar(player: Player?): Model?
    player = player or lp
    if not player then return end
    for _, car in workspace.Vehicles:GetChildren() do
        if car:GetAttribute("Owner") == player.Name then
            return car
        end
    end
    return nil
end

function betterFunctions.getPlayerAtv(player: Player?): Model?
    player = player or lp
    if not player then return end
    for _, car in workspace.ATVs:GetChildren() do
        if car:GetAttribute("Owner") == player.Name then
            return car
        end
    end
    return nil
end

function betterFunctions.getPlayerBoat(player: Player?): Model?
    player = player or lp
    if not player then return end
    for _, boat in {workspace.Boats:GetChildren(), workspace.BoatsWithELS:GetChildren()} do
        if boat:GetAttribute("Owner") == player.Name then
            return boat
        end
    end
    return nil
end

function betterFunctions.isLocalPlayerDriving(): boolean
    if lp.PlayerGui.GameGui.VehicleGui:FindFirstChild("Vehicle Interface") then
        return true
    end
    return false
end

function betterFunctions.isPS(): boolean
    return PrivateServers:WaitForChild("IsReserved").Value
end

function betterFunctions.getPSSettings(): { any }?
    if betterFunctions.isPS() then
        return PrivateServers:WaitForChild("GetSettings"):InvokeServer("GetSettings").Data or {}
    else
        return nil
    end
end

function betterFunctions.getPSList(): { any }
    return PrivateServers:WaitForChild("GetServers"):InvokeServer()
end

function betterFunctions.getPSFromList(): { any }?
    if betterFunctions.isPS() then
        local settings = betterFunctions.getPSSettings()
        local list = betterFunctions.getPSList()
        if list then
            return list[settings.UniqueKey]
        end
    end
    return nil
end

function betterFunctions.joinPS(psCode): string
    return PrivateServers:WaitForChild("JoinServer"):InvokeServer(psCode, false, false, "JoinServer")
end

function betterFunctions.leavePSQueue(): string
    return PrivateServers:WaitForChild("LeaveQueue"):InvokeServer()
end

function betterFunctions.createMapIcon(name: string, icon: string, isNotObjective: boolean)
    local mapMarkers = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("MapMarkers"))

    setreadonly(mapMarkers.icons, false)
    mapMarkers.icons[name] = icon
    setreadonly(mapMarkers.icons, true)

    if isNotObjective then
        local _, nonObjectiveIcons = debug.getupvalue(mapMarkers.isObjective, 1)
        if type(nonObjectiveIcons) == "table" then
            nonObjectiveIcons[name] = true
        end
    end
end

return betterFunctions