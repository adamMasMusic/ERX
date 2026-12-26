--[[
TODO
add my own car mods button
sit in nearest car button
make certain parts of map non collide like barrier between highways
]]

if _G.ERXQoL then
	warn("QoL already loaded or is loading!")
	return
end

_G.ERXQoL = true

local betterFunctions = loadstring(game:HttpGet("https://raw.githubusercontent.com/adamMasMusic/ERX/refs/heads/main/betterFunctions.luau"))()
loadstring(game:HttpGet("https://raw.githubusercontent.com/adamMasMusic/ERX/refs/heads/main/structure.lua"))()

repeat task.wait() until _G.ERXStructure

local Players = cloneref(game:GetService("Players"))
local RunService = cloneref(game:GetService("RunService"))
local ReplicatedStorage = cloneref(game:GetService("ReplicatedStorage"))
local userInputService = game:GetService("UserInputService")

local mapMarkers = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("MapMarkers"))
local lp = Players.LocalPlayer

local WindUI = _G.WindUI
local Window = _G.Window
local ConfigManager = Window.ConfigManager
local structure = _G.ERXStructure
local QoLConfig = ConfigManager:CreateConfig("ERXQoL")

local QoLSettings = {
    autoNoclip = false,

    flingKeybindEnabled = false,
    currentFlingKeybind = Enum.KeyCode.V,

    noclipKeybindEnabled = false,
    currentNoclipKeybind = Enum.KeyCode.C,

    respawnKeybindEnabled = false,
    currentRespawnKeybind = Enum.KeyCode.Z,

    invisibilityKeybindEnabled = false,
    currentInvisibilityKeybind = Enum.KeyCode.X,

	showAllMapEnabled = false,
	showAllStolenMapEnabled = false
}

local QoLTab = Window:Tab({ Title = "QoL", Icon = "settings", Locked = false })

--[[
    FLING UI
]]

QoLTab:Section({ Title = "Flinging" })

local autoNoclipToggle = QoLTab:Toggle({
    Title = "Auto noclip",
	Desc = "Auto toggles noclip for walk fling and car fling",
	Value = false,
    Callback = function(state)
        QoLSettings.autoNoclip = state
    end
})
QoLConfig:Register("autoNoclipToggle", autoNoclipToggle)

local WalkFling; WalkFling = hookfunction(structure.trolling.WalkFling.Callback, function(...)
    if QoLSettings.autoNoclip then
        structure.localPlayer.Noclip__Set(...)
        WalkFling(...)
    else
        WalkFling(...)
    end
end)
local CarFling; CarFling = hookfunction(structure.trolling.CarFling.Callback, function(...): ...any
    if QoLSettings.autoNoclip then
        structure.vehiclemods.VehicleNoclip__Set(...)
        CarFling(...)
    else
        CarFling(...)
    end
end)

local flingKeybindToggle = QoLTab:Toggle({
	Title = "Enable Fling Keybind",
	Desc = "Choose if you want the fling keybind enabled",
	Value = false,
	Callback = function(state)
		QoLSettings.flingKeybindEnabled = state
	end
})
QoLConfig:Register("flingKeybindToggle", flingKeybindToggle)
local flingKeybind = QoLTab:Keybind({
	Title = "Fling Keybind",
	Desc = "Toggle fling with a single press of a button (if you are in car it does car fling otherwise walk fling)",
	Value = "V",
	Callback = function(v)
		QoLSettings.currentFlingKeybind = Enum.KeyCode[v]
	end,
})
QoLConfig:Register("flingKeybind", flingKeybind)

--[[
    NOCLIP UI
]]

QoLTab:Section({ Title = "Noclip" })

local noclipKeybindToggle = QoLTab:Toggle({
	Title = "Enable Noclip Keybind",
	Desc = "Choose if you want the noclip keybind enabled",
	Value = false,
	Callback = function(state)
		QoLSettings.noclipKeybindEnabled = state
	end,
})
QoLConfig:Register("noclipKeybindToggle", noclipKeybindToggle)

local noclipKeybind = QoLTab:Keybind({
	Title = "Noclip Keybind",
	Desc = "Toggle noclip with a single press of a button (if you are in car it does car noclip otherwise normal noclip)",
	Value = "C",
	Callback = function(v)
		QoLSettings.currentNoclipKeybind = Enum.KeyCode[v]
	end,
})
QoLConfig:Register("noclipKeybind", noclipKeybind)

--[[
    RESPAWN UI
]]

QoLTab:Section({ Title = "Respawn" })

local respawnKeybindToggle = QoLTab:Toggle({
	Title = "Enable Respawn Keybind",
	Desc = "Choose if you want the respawn keybind enabled",
	Value = false,
	Callback = function(state)
		QoLSettings.respawnKeybindEnabled = state
	end,
})
QoLConfig:Register("respawnKeybindToggle", respawnKeybindToggle)

local respawnKeybind = QoLTab:Keybind({
	Title = "Respawn Keybind",
	Desc = "Respawn yourself with a single press of a key.",
	Value = "Z",
	Callback = function(v)
		QoLSettings.currentRespawnKeybind = Enum.KeyCode[v]
	end,
})
QoLConfig:Register("respawnKeybind", respawnKeybind)

--[[
    INVIS for when ERX adds it back ig (like never)
]]

QoLTab:Section({ Title = "Invisibility" })

local invisibilityKeybindToggle = QoLTab:Toggle({
	Title = "Enable Invisibility Keybind (Waiting for ERX to add it back)",
	Desc = "Choose if you want the invisibility keybind enabled",
	Value = false,
    Locked = true,
	Callback = function(state)
		QoLSettings.invisibilityKeybindEnabled = state
	end,
})
QoLConfig:Register("invisibilityKeybindToggle", invisibilityKeybindToggle)

local invisibilityKeybind = QoLTab:Keybind({
	Title = "Invisibility Keybind",
	Desc = "Toggle your invisibility with a single press of a key.",
	Value = "X",
	Callback = function(v)
		QoLSettings.currentInvisibilityKeybind = Enum.KeyCode[v]
	end,
})
QoLConfig:Register("invisibilityKeybind", invisibilityKeybind)

--[[
	MAP UI
]]

--betterFunctions.createMapIcon("QoLPlayer", "rbxassetid://6577487021", true) -- cant render small icon without hooking bs
--betterFunctions.createMapIcon("QoLStolenVehicle", "rbxassetid://16360736594", true)

QoLTab:Section({ Title = "Map" })

local showAllMapToggle = QoLTab:Toggle({
	Title = "Show everyone on minimap",
	Value = false,
	Callback = function(state)
		QoLSettings.showAllMapEnabled = state
	end,
})
QoLConfig:Register("showAllMapToggle", showAllMapToggle)

local showAllStolenMapToggle = QoLTab:Toggle({
	Title = "Show all stealable cars on minimap",
	Value = false,
	Callback = function(state)
		QoLSettings.showAllStolenMapEnabled = state
	end,
})
QoLConfig:Register("showAllStolenMapToggle", showAllStolenMapToggle)

--[[
	PS UI
]]

if betterFunctions.isPS() then
	QoLTab:Section({ Title = "Private Server" })

	QoLTab:Button({
		Title = "Rejoin",
		Locked = false,
		Callback = function()
			local settings = betterFunctions.getPSSettings()
			betterFunctions.joinPS(settings.UniqueKey)
		end
	})

	local psInfo = QoLTab:Code({
		Title = "Private server info",
		Code = ""
	})

	local function updatePSInfo()
		local settings = betterFunctions.getPSSettings()
		psInfo:SetCode(string.format([[Name: %s
Join code: %s
Devices allowed: %s]],
			settings.Name, settings.CurrKey, settings.DevicesAllowed)
		)
	end
	updatePSInfo()
	task.spawn(function()
		while task.wait(30) do
			updatePSInfo()
		end
	end)
end

--[[
	RANDOM UI
]]

QoLTab:Section({ Title = "Random" })

QoLTab:Button({
	Title = "Save Config",
	Desc = "Saves your config so it can be loaded next time",
	Locked = false,
	Callback = function()
		QoLConfig:Save()
	end
})

QoLTab:Button({
	Title = "Add to custom features",
	Desc = "Adds this script to custom features so it loads every time with ERX",
	Locked = false,
	Callback = function()
		appendfile(
            "ERX/CustomFeatures.lua",
[[
--QoL for ERX
task.spawn(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/adamMasMusic/ERX/refs/heads/main/QoL.lua"))()
end)
]])
	end
})

--[[
	CONFIG MANAGER
]]

local SettingsTab = _G.ERXStructure.settings.Tab

local loaderConfig = ConfigManager:CreateConfig("ERX_ERLC_Config_Manager")
loaderConfig:RegisterAll()

local configs = {}
local cleanConfigs = {}
local configNames = {}

if not isfolder("ERX/config/saved") then
	makefolder("ERX/config/saved")
end

local configDropdown = SettingsTab:Dropdown({
    Title = "Load config",
    Values = configNames,
	AllowNone = true,
    Callback = function(option)
		if option == "" or not option then return end
		local configToLoad
		for key, name in cleanConfigs do
			if name == option then
				configToLoad = configs[key]
				break
			end
		end

        local found = false
		local currentConfig = readfile("ERX/config/ERX_ERLC.json")
		for _, config in listfiles("ERX/config/saved") do
			if currentConfig == readfile(config) then
				found = true
				break
			end
		end

		if #listfiles("ERX/config/saved") == 0 then found = true end

		if not found then
			WindUI:Popup({
			    Title = "Config not saved!",
			    Icon = "info",
			    Content = "Your current config is not saved, are you sure you want to lose it?",
			    Buttons = {
			        {
			            Title = "Cancel",
			            Callback = function() end,
			            Variant = "Tertiary",
			        },
			        {
			            Title = "Continue",
			            Icon = "arrow-right",
			            Callback = function()
							writefile("ERX/config/ERX_ERLC_Config_Manager.json", configToLoad)
							loaderConfig:Load()
							betterFunctions.notify(option, "Config loaded")
						end,
			            Variant = "Primary",
			        }
			    }
			})
		else
			writefile("ERX/config/ERX_ERLC_Config_Manager.json", configToLoad)
			loaderConfig:Load()
			betterFunctions.notify(option, "Config loaded")
		end
    end
})

local function updateConfigs()
	configNames = {}
	for _, config in listfiles("ERX/config/saved") do
		configs[config] = readfile(config)
		local clean = config:sub(18):gsub(".json", "")
		cleanConfigs[config] = clean
		table.insert(configNames, clean)
	end
	configDropdown:Select()
	configDropdown:Refresh(configNames)
end

updateConfigs()
task.spawn(function() while task.wait(600) do updateConfigs() end end)

local currentInput = "DefaultName"
SettingsTab:Input({
    Title = "Config name",
    Value = "DefaultName",
    Type = "Input",
    Placeholder = "Enter config name...",
    Callback = function(input) 
        currentInput = input
		updateConfigs()
    end
})

SettingsTab:Button({
	Title = "Save Config",
	Desc = "Saves the config with the above name so it can be loaded later",
	Locked = false,
	Callback = function()
		local found = false
		for _, configName in configNames do
			if currentInput == configName then
				found = true
				break
			end
		end

		if found then
			WindUI:Popup({
			    Title = "Config already exists!",
			    Icon = "info",
			    Content = "A config with this name already exists, are you sure you want to overwrite it?",
			    Buttons = {
			        {
			            Title = "Cancel",
			            Callback = function() end,
			            Variant = "Tertiary",
			        },
			        {
			            Title = "Continue",
			            Icon = "arrow-right",
			            Callback = function()
							writefile(`ERX/config/saved/{currentInput}.json`, readfile("ERX/config/ERX_ERLC.json"))
							betterFunctions.notify("Saved", "Your config was saved as " .. currentInput)
						end,
			            Variant = "Primary",
			        }
			    }
			})
		else
			writefile(`ERX/config/saved/{currentInput}.json`, readfile("ERX/config/ERX_ERLC.json"))
			betterFunctions.notify("Saved", "Your config was saved as " .. currentInput)
		end
		updateConfigs()
	end
})

SettingsTab:Button({
	Title = "Refresh configs",
	Locked = false,
	Callback = function()
		updateConfigs()
	end
})

--[[
	MAP
]]

task.spawn(function()
	RunService.RenderStepped:Connect(function(dt: number)
		if QoLSettings.showAllMapEnabled then
			for _, player in Players:GetChildren() do
				if player ~= lp then
					mapMarkers.show(`QoLPlayer{player.UserId}`, {
						icon = "Player",
						position = player:WaitForChild("LastLocation").Value or Vector3.zero,
						label = player.DisplayName,
						color = player.TeamColor.Color,
						group = "QoLPlayers",
						track = player
					})
				end
			end
		else
			mapMarkers.hideGroup("QoLPlayers")
		end
		if QoLSettings.showAllStolenMapEnabled then
			for _, car in workspace.BountyVehicles.Vehicles:GetChildren() do
				mapMarkers.show(`QoLStolen{car.Name}`, {
					icon = "StolenVehicle",
					position = car:GetPivot().Position,
					label = car.Name,
					color = Color3.new(0, 1, 0),
					group = "QolStolen"
				})
				car.Destroying:Once(function()
					mapMarkers.hide(`QoLStolen{car.Name}`)
				end)
			end
		else
			mapMarkers.hideGroup("QolStolen")
		end
	end)
end)

--[[
	KEEP LOADED
]]

task.spawn(function()
	for _, car in workspace.BountyVehicles.Vehicles:GetChildren() do
		car.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
		lp:RequestStreamAroundAsync(car:GetPivot().Position, 1)
	end
	for _, car in workspace.Vehicles:GetChildren() do
		car.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
		lp:RequestStreamAroundAsync(car:GetPivot().Position, 1)
	end
	for _, player in Players:GetChildren() do
		if player.Character then
			player.Character.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
			lp:RequestStreamAroundAsync(player:WaitForChild("LastLocation").Value, 1)
		end
	end
	workspace.BountyVehicles.Vehicles.ChildAdded:Connect(function(car: Model)
		car.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
		lp:RequestStreamAroundAsync(car:GetPivot().Position, 1)
		betterFunctions.notify("New bounty car spawned", `value: {car:GetAttribute("Price")}`)
	end)
	workspace.Vehicles.ChildAdded:Connect(function(car: Model)
		car.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
		lp:RequestStreamAroundAsync(car:GetPivot().Position, 1)
	end)
	Players.PlayerAdded:Connect(function(player: Player)
		player.CharacterAdded:Connect(function(char: Model)
			char.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
			lp:RequestStreamAroundAsync(char:GetPivot().Position, 1)
		end)
	end)
end)

--[[
	KEYBINDS
]]

task.spawn(function()
	userInputService.InputBegan:Connect(function(input, proc)
		if proc or not _G.WindUI then
			return
		end

		if QoLSettings.flingKeybindEnabled and input.KeyCode == QoLSettings.currentFlingKeybind then
			if
				game.Players.LocalPlayer.Character
				and game.Players.LocalPlayer.Character.Humanoid
				and game.Players.LocalPlayer.Character.Humanoid.SeatPart
				and game.Players.LocalPlayer.Character.Humanoid.SeatPart:IsDescendantOf(workspace.Vehicles)
			then
				local o = structure.trolling.CarFling.Value
				structure.trolling.CarFling:Set(not o)
			else
				local o = structure.trolling.WalkFling.Value
				structure.trolling.WalkFling:Set(not o)
			end
		end
		if QoLSettings.noclipKeybindEnabled and input.KeyCode == QoLSettings.currentNoclipKeybind then
			if
				game.Players.LocalPlayer.Character
				and game.Players.LocalPlayer.Character.Humanoid
				and game.Players.LocalPlayer.Character.Humanoid.SeatPart
				and game.Players.LocalPlayer.Character.Humanoid.SeatPart:IsDescendantOf(workspace.Vehicles)
			then
				local o = structure.vehiclemods.NoCollision.Value
				structure.vehiclemods.NoCollision:Set(not o)
			else
				local o = structure.localplayer.Noclip.Value
				structure.localplayer.Noclip:Set(not o)
			end
		end
		if QoLSettings.invisibilityKeybindEnabled and input.KeyCode == QoLSettings.currentInvisibilityKeybind then
			local o = structure.trolling.Invisibility.Value
			--structure.trolling.Invisibility:Set(not o)
		end
		if QoLSettings.respawnKeybindEnabled and input.KeyCode == QoLSettings.currentRespawnKeybind then
			structure.main.Respawn.Callback()
		end
	end)
end)

QoLConfig:Load()

WindUI:Notify({
	Title = "QoL loaded",
	Content = "Enjoy your fancy keybinds and settings!",
	Duration = 3,
})
