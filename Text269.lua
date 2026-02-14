-- =========================
-- TOGGLE PROXIMITY LOS
-- =========================

if _G.NO_LOS_PROMPTS then
	-- 🔴 APAGAR
	_G.NO_LOS_PROMPTS = false
	print("Proximity NOCLIP OFF")

	-- Restaurar prompts existentes
	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("ProximityPrompt") then
			obj.RequiresLineOfSight = true
		end
	end

	return
end

-- 🟢 ENCENDER
_G.NO_LOS_PROMPTS = true
print("Proximity NOCLIP ON")

-- Quitar LineOfSight a todos los actuales
for _, obj in pairs(workspace:GetDescendants()) do
	if obj:IsA("ProximityPrompt") then
		obj.RequiresLineOfSight = false
	end
end

-- Detectar nuevos prompts
if not _G.PROMPT_CONNECTION then
	_G.PROMPT_CONNECTION = workspace.DescendantAdded:Connect(function(obj)
		if _G.NO_LOS_PROMPTS and obj:IsA("ProximityPrompt") then
			obj.RequiresLineOfSight = false
		end
	end)
end
