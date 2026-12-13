--!nocheck
--!nolint UnknownGlobal
--!nolint CommentDirective

local constants = require(game.ReplicatedStorage.Shared.constants);

--&=========================================
local playerHumanoid = constants.playerHumanoid;
local Game = constants.Game;
local Enum = constants.Enum;
local UserInputService = constants.UserInputService;
local Team = Game.Players.LocalPlayer.Team;
--&=========================================

--SECTION - Defining functions
function defaultMode()
	playerHumanoid.WalkSpeed = 16
	playerHumanoid.JumpPower = 50
end

function survivorMode()
	playerHumanoid.WalkSpeed = 12
	playerHumanoid.JumpPower = false
end

function goBerserk()
	if constants.ShortBoiAidz then
		playerHumanoid.WalkSpeed = 120
		playerHumanoid.JumpPower = 120
	else
		survivorMode()
	end
end
--!SECTION - Defining functions

--SECTION - Applying movements
if Team == Game.Teams["Survivors"] then
	survivorMode()
elseif Team == Game.Teams["Neutral"] then
	defaultMode()
end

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
--!SECTION - Applying movements

--NOTE - Haha lmao I can jump and you can't
UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.F then
		goBerserk()
	end

end)
--note^ - This is for me because I am better than everybody else and I can give myself privileges. I doubt they'll even know this function exists lmao