--!nocheck
--!nolint UnknownGlobal
--!nolint LocalShadow

--&=======================
--NOTE - Likely very inefficient but i'm the programmer and it makes it easier for me so suck shit
--NOTE - I don't even think these are 'constants' so to speak
--&=======================

return {
  Enum = Enum,
  Game = game,
  UserInputService = DataModel:GetService("UserInputService"),
  Character = DataModel.Players.LocalPlayer.Character,
  Humanoid = DataModel.Players.LocalPlayer.Character:WaitForChild("Humanoid"),
  playerHumanoid = DataModel.Players.LocalPlayer.Character.Humanoid,
  ShortBoiAidz = DataModel.Players:FindFirstChild("ShortBoiAidz"),
}