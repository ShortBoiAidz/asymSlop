local _constants = require(game.ReplicatedStorage.Shared.constants)
local playerEvilness = 0

game.Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		playerEvilness = playerEvilness + 1
		print(playerEvilness)
	end)
end)