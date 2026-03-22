-- 🍒 Cherry Hub - Backpack AutoHeal

repeat task.wait() until game:IsLoaded()

local player = game.Players.LocalPlayer

local cps = 3 -- jangan tinggi dulu
local delayTime = 1 / cps

local function getCharacter()
	return player.Character or player.CharacterAdded:Wait()
end

local function getFruit()
	local backpack = player:FindFirstChild("Backpack")
	if not backpack then return nil end
	
	for _,tool in pairs(backpack:GetChildren()) do
		if tool:IsA("Tool") and tool.Name == "Bloodfruit" then
			return tool
		end
	end
	
	return nil
end

task.spawn(function()
	while true do
		task.wait(delayTime)
		
		local character = getCharacter()
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local fruit = getFruit()
		
		if fruit and humanoid then
			humanoid:EquipTool(fruit)
			task.wait(0.1)
			fruit:Activate()
		end
	end
end)

print("🍒 Backpack AutoHeal Running...")