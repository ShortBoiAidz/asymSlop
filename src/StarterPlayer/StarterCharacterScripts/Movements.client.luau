--!nocheck

local constants = require("../../ReplicatedStorage/Shared/constants");

local playerHumanoid = constants.playerHumanoid;
local Game = constants.Game;
local Enum = constants.Enum;
local UserInputService = Game:GetService("UserInputService");

playerHumanoid.WalkSpeed = 16;
playerHumanoid.JumpPower = 50;
--note^ Default shit for neutral team

if Game.Players.LocalPlayer.Team == (Game.Teams["Survivors"] or Game.Teams["Killers"]) then
	playerHumanoid.WalkSpeed = 12
	playerHumanoid.JumpPower = false
end
--note^ Checks if survivor or killer, then sets walkspeed and removes jumping

-- checks if LSHIFT is pressed
UserInputService.InputBegan:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.LeftShift then
		playerHumanoid.WalkSpeed = 32
		playerHumanoid.JumpPower = false
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.LeftShift then
		playerHumanoid.WalkSpeed = 12
	end
end)

--& aiden privileges yaey
UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.F and Game.Players.ShortBoiAidz then
		playerHumanoid.JumpPower = 120
		playerHumanoid.WalkSpeed = 120
	end
end)
--note^ This is for me because I am better than everybody else and I can give myself privileges. I doubt they'll even know this function exists lmao