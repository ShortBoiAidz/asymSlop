-- Name: GivePlayerAccessory
-- Location of script: ServerScriptService
-- Script Type: Script

local Players = game:GetService("Players")
local InsertService = game:GetService("InsertService")

-- The Asset ID of your pre-made Accessory Model on Roblox.
-- This ID should refer to a full Accessory item (containing a Handle, Attachments, and visual parts)
-- published as a single asset.
local ACCESSORY_ASSET_ID = 135675477176945 -- Your provided Asset ID for the accessory model

-- This function is called every time a player's character spawns or respawns.
local function onCharacterAdded(character)
	local player = Players:GetPlayerFromCharacter(character)
	if not player then
		warn("GivePlayerAccessory: Could not find player from character: " .. character.Name)
		return
	end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoid then
		warn("GivePlayerAccessory: Humanoid not found in character: " .. character.Name)
		return
	end

	-- Attempt to load the accessory model from the Asset ID.
	local loadedModel = nil
	local success, result = pcall(function()
		return InsertService:LoadAsset(ACCESSORY_ASSET_ID)
	end)

	if success and result and result:IsA("Model") then
		loadedModel = result
	else
		warn("GivePlayerAccessory: Failed to load asset ID: " .. ACCESSORY_ASSET_ID .. ". Error: " .. tostring(result))
		return
	end

	-- Find the Accessory instance within the loaded model.
	-- A properly published Accessory asset will typically contain an 'Accessory' instance as a child.
	local accessoryToGive = loadedModel:FindFirstChildOfClass("Accessory")

	if accessoryToGive then
		-- Parent the accessory directly to the Humanoid.
		-- This will automatically attach it if its Handle has a matching Attachment.
		humanoid:AddAccessory(accessoryToGive)

		-- After the accessory is moved to the Humanoid, destroy the temporary loaded model.
		-- This prevents clutter in the workspace.
		loadedModel:Destroy()
	else
		warn("GivePlayerAccessory: Could not find an 'Accessory' instance inside the loaded model for ID: " .. ACCESSORY_ASSET_ID .. ". Please ensure your asset is a complete Accessory model.")
		loadedModel:Destroy() -- Still destroy the model even if no accessory was found
	end
end

-- This function is called when a player first joins the game.
local function onPlayerAdded(player)
	-- Connect the 'onCharacterAdded' function to the 'CharacterAdded' event for this player.
	-- This ensures the accessory is given every time their character spawns.
	player.CharacterAdded:Connect(onCharacterAdded)

	-- If the character has already loaded by the time 'PlayerAdded' fires,
	-- call 'onCharacterAdded' manually to give the accessory immediately.
	if player.Character then
		onCharacterAdded(player.Character)
	end
end

-- Connect the 'onPlayerAdded' function to the 'PlayerAdded' event,
-- so it runs for every player who joins the game.
Players.PlayerAdded:Connect(onPlayerAdded)

-- Explanation:
-- This server-side script now uses `InsertService:LoadAsset()` to give a pre-made accessory model
-- to each player every time they join the game and every time their character respawns.
--
-- 1. **`ACCESSORY_ASSET_ID`**: This variable holds the Asset ID of your complete accessory model.
--    **Crucially**, this ID (`135675477176945`) **MUST** be the Asset ID of a published Roblox `Accessory`
--    item (a `Model` containing an `Accessory` instance, which itself contains a `Handle` with an `Attachment`).
--    If this ID refers only to a raw `MeshPart` or `Part`, this script will issue a warning because it
--    won't find an `Accessory` instance to equip.
--
-- 2. **`onCharacterAdded(character)` Function**:
--    - It gets the player's `Humanoid`.
--    - It attempts to load the asset using `InsertService:LoadAsset(ACCESSORY_ASSET_ID)`. This returns a `Model`
--      containing the accessory. `pcall` is used to safely handle potential errors during asset loading.
--    - It then searches for an `Accessory` instance inside this loaded `Model`.
--    - If an `Accessory` is found, it uses `humanoid:AddAccessory()` to equip it to the character.
--    - The temporary `loadedModel` is then immediately destroyed to prevent it from cluttering the `Workspace`.
--    - If no `Accessory` instance is found within the loaded model (e.g., if the Asset ID was for just a `Part` or `MeshPart`),
--      a warning is issued, and the loaded model is still destroyed.
--
-- 3. **`onPlayerAdded(player)` Function**: This function is triggered when a new player joins the game.
--    - It connects the `onCharacterAdded` function to the player's `CharacterAdded` event, ensuring the accessory
--      is added for every subsequent character spawn.
--    - It also checks if the character is already present (which can happen sometimes) and calls `onCharacterAdded`
--      immediately if so.
--
-- 4. **`Players.PlayerAdded:Connect(onPlayerAdded)`**: This line starts the entire process, listening for any new players.
