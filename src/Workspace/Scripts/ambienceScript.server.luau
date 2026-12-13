--!nocheck

local backgroundMusic = game.SoundService.backgroundMusic

local function music()
	if not backgroundMusic.IsPlaying then
		backgroundMusic:Play()
	end
end

music()