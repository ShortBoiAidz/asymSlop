-- Name: CustomR6Animations
-- Location of script: StarterPlayer.StarterCharacterScripts
-- Script Type: LocalScript
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

-- Custom R6 Animation IDs
local IDLE_ANIMATION_ID = 110507437866112 
local WALK_ANIMATION_ID = 98099962793762           
local RUN_ANIMATION_ID = 98099962793762               
local JUMP_ANIMATION_ID = 140467345406924             
local FALL_ANIMATION_ID = 99187080240268             
local SWIM_ANIMATION_ID = 0              
local SWIM_IDLE_ANIMATION_ID = 0        

local function setupCharacterAnimations(character)
	local humanoid = character:WaitForChild("Humanoid")
	local animateScript = character:WaitForChild("Animate", 5)

	if not animateScript then
		warn("RoCode v1 (Balanced): Default 'Animate' script not found in character after 5 seconds. Custom animations will not be applied.")
		return
	end

	local function updateAnimation(folderName, animationPartName, animationId)
		if animationId ~= 0 then
			local animFolder = animateScript:FindFirstChild(folderName)
			if animFolder then
				local anim = animFolder:FindFirstChild(animationPartName)
				if anim and anim:IsA("Animation") then
					anim.AnimationId = "rbxassetid://" .. animationId
				else
					warn("RoCode v1 (Balanced): Could not find or verify '" .. animationPartName .. "' for '" .. folderName .. "' within the Animate script.")
				end
			else
				warn("RoCode v1 (Balanced): Could not find the '" .. folderName .. "' folder within the 'Animate' script.")
			end
		end
	end

	updateAnimation("idle", "Animation1", IDLE_ANIMATION_ID)
	updateAnimation("idle", "Animation2", IDLE_ANIMATION_ID)

	updateAnimation("walk", "WalkAnim", WALK_ANIMATION_ID)

	updateAnimation("run", "RunAnim", RUN_ANIMATION_ID)

	updateAnimation("jump", "JumpAnim", JUMP_ANIMATION_ID)

	updateAnimation("fall", "FallAnim", FALL_ANIMATION_ID)

	updateAnimation("swim", "Swim", SWIM_ANIMATION_ID)
	updateAnimation("swimidle", "SwimIdle", SWIM_IDLE_ANIMATION_ID)
end

localPlayer.CharacterAdded:Connect(function(character)
	setupCharacterAnimations(character)
end)

if localPlayer.Character then
	setupCharacterAnimations(localPlayer.Character)
end