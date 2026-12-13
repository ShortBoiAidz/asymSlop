local UserInputService = game:GetService("UserInputService")
local Character = script.Parent
local Humanoid = Character:WaitForChild("Humanoid")
local playerHumanoid = game.Players.LocalPlayer.Character.Humanoid

-- default shit for neutral team
playerHumanoid.WalkSpeed = 16
playerHumanoid.JumpPower = 50

-- checks if survivor or killer, then sets walkspeed and removes jumping
if game.Players.LocalPlayer.Team == (game.Teams["Survivors"] or game.Teams["Killers"]) then
	playerHumanoid.WalkSpeed = 12
	playerHumanoid.JumpPower = false
end

-- checks if LSHIFT is pressed
UserInputService.InputBegan:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.LeftShift then
		playerHumanoid.WalkSpeed = 32
		playerHumanoid.JumpPower = false
	end
end)

-- checks if LSHIFT isn't being pressed anymore
UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.LeftShift then
		playerHumanoid.WalkSpeed = 12
	end
end)

-- this is for me
UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.F and game.Players.ShortBoiAidz then
		playerHumanoid.JumpPower = 120
		playerHumanoid.WalkSpeed = 120
	end
end)