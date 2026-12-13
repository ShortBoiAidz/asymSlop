--note^ Likely very inefficient but i'm the programmer and it makes it easier for me so suck shit
--!nocheck
--!nolint UnknownGlobal
--!nolint LocalShadow

local DataModel = game
local Enum = Enum
local Character = DataModel.Players.LocalPlayer.Character

return {
  Enum = Enum,
  Game = DataModel,
  Character = Character,
  UserInputService = DataModel:GetService("UserInputService"),
  Humanoid = Character:WaitForChild("Humanoid"),
  playerHumanoid = DataModel.Players.LocalPlayer.Character.Humanoid,
}