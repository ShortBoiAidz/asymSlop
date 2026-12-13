local _constants = require(game.ReplicatedStorage.Shared.constants)


function music()
	local backgroundMusic = game.SoundService.backgroundMusic
	if not backgroundMusic.IsPlaying then
		backgroundMusic:Play()
	end
end

music()