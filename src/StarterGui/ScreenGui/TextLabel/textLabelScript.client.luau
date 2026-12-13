local textLabel = script.Parent
local constants = require(game.ReplicatedStorage.Shared.constants)

local function showTextLabel()
	if not constants.ShortBoiAidz then
		textLabel.Visible = false
	end
end

showTextLabel()