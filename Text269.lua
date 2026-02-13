-- ======================
-- MAN ESP BOX (TOGGLE)
-- ======================

if _G.MAN_ESP then
	_G.MAN_ESP = false
	print("MAN ESP: OFF")

	if _G.MAN_ESP_DATA then
		for model, box in pairs(_G.MAN_ESP_DATA) do
			if box then
				pcall(function()
					box:Destroy()
				end)
			end
		end
	end

	return
end

_G.MAN_ESP = true
_G.MAN_ESP_DATA = {}
print("MAN ESP: ON")

-- ======================
-- SERVICIOS
-- ======================
local RunService = game:GetService("RunService")
local humFolder = workspace:WaitForChild("Hum")

local ESPs = _G.MAN_ESP_DATA

-- ======================
-- FUNCIONES
-- ======================
local function getMainPart(model)
	return model:FindFirstChild("HumanoidRootPart")
		or model:FindFirstChildWhichIsA("BasePart")
end

local function createESP(manModel)
	if not _G.MAN_ESP then return end

	local parentModel = manModel.Parent
	if not parentModel then return end
	if ESPs[parentModel] then return end

	local mainPart = getMainPart(manModel)
	if not mainPart then return end

	-- Crear Box
	local box = Instance.new("BoxHandleAdornment")
	box.Adornee = mainPart
	box.Size = manModel:GetExtentsSize()
	box.AlwaysOnTop = true
	box.ZIndex = 5
	box.Color3 = Color3.fromRGB(0,255,0)
	box.Transparency = 0.7
	box.Parent = mainPart

	-- Nombre arriba
	local size = manModel:GetExtentsSize()
	local offsetY = size.Y/2 + 1.5

	local billboard = Instance.new("BillboardGui")
	billboard.Adornee = mainPart
	billboard.Size = UDim2.new(0,120,0,30)
	billboard.StudsOffset = Vector3.new(0, offsetY, 0)
	billboard.AlwaysOnTop = true
	billboard.Parent = box

	local text = Instance.new("TextLabel")
	text.Size = UDim2.new(1,0,1,0)
	text.BackgroundTransparency = 1
	text.Text = parentModel.Name
	text.TextColor3 = Color3.fromRGB(0,255,0)
	text.TextStrokeTransparency = 0
	text.TextStrokeColor3 = Color3.new(0,0,0)
	text.TextSize = 16
	text.Font = Enum.Font.GothamBold
	text.Parent = billboard

	ESPs[parentModel] = box
end

local function removeESP(parentModel)
	if ESPs[parentModel] then
		pcall(function()
			ESPs[parentModel]:Destroy()
		end)
		ESPs[parentModel] = nil
	end
end

-- ======================
-- LOOP
-- ======================
RunService.RenderStepped:Connect(function()
	if not _G.MAN_ESP then return end

	local activeModels = {}

	for _, obj in pairs(humFolder:GetDescendants()) do
		if obj:IsA("Model") and obj.Name == "Man1" then
			if obj.Parent and obj.Parent.Name:match("^Man") then
				activeModels[obj.Parent] = obj
				createESP(obj)
			end
		end
	end

	for model,_ in pairs(ESPs) do
		if not activeModels[model] then
			removeESP(model)
		end
	end
end)
