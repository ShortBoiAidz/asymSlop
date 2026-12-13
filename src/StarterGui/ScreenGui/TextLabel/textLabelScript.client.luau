local textLabel = script.Parent

local function showTextLabel()
	if not game.Players.ShortBoiAidz then
		textLabel.Visible = false
	end
end

showTextLabel()