local evilnessOfPlayer = 0

game.Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		evilnessOfPlayer += 1
		print(evilnessOfPlayer)
	end)
end)