loadstring(game:HttpGet('https://raw.githubusercontent.com/23584890704232/Iris/refs/heads/main/UNC_INIT.lua'))()
local Iris = getgenv().IRIS.Init(game.CoreGui)

-- Template made by MechanicManAaron
-- Iris v2.5.0 Fork created by MechanicManAaron
-- Feel free to use this template for any script you want to make as well

local _hubName = "Script Hub Name"
local _gameName = "Game Name"
local _version = "1.0.0"
local _toggle_key = Enum.KeyCode.K

local Tabs = {
	["Main"] = function()
		Iris.Text("Hello World!")
	end,
}

-- DO NOT REMOVE ANYTHING BELOW UNLESS YOU KNOW WHAT YOU'RE DOING

local _window

Iris:Connect(function()
	_window = Iris.Window({`{_hubName} - {_gameName} - v{_version}`})
		Iris.TabBar()
			for tab, contents in Tabs do
				Iris.Tab(tab)
				contents()
				Iris.End()
			end
		Iris.End()
	Iris.End()
end)

game:GetService("UserInputService").InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode ~= _toggle_key then return end
	_window.state.isOpened:set(not _window.state.isOpened.value)
end)
