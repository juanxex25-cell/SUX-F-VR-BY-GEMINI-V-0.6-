--========================================
-- SUX F VR BY GEMINI
-- FAKE VR EN TERCERA PERSONA (R6 & R15)
-- CON 3 MINI JOYSTICKS SUAVES (IZQ, DER, CAB)
-- PALETA VERDE Y NEGRO
--========================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local function getSafeGuiParent()
	local okGetHui, hui = pcall(function()
		return typeof(gethui) == "function" and gethui() or nil
	end)
	if okGetHui and hui then
		return hui
	end

	local okCore, coreGui = pcall(function()
		return game:GetService("CoreGui")
	end)
	if okCore and coreGui then
		local testOk = pcall(function()
			local f = Instance.new("Folder")
			f.Parent = coreGui
			f:Destroy()
		end)
		if testOk then
			return coreGui
		end
	end

	return playerGui
end

local guiParent = getSafeGuiParent()

local oldGui = guiParent:FindFirstChild("SUX_F_VR")
if oldGui then
	oldGui:Destroy()
end

-- GUI PRINCIPAL

local gui = Instance.new("ScreenGui")
gui.Name = "SUX_F_VR"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = guiParent

-- SONIDO DE CLIC

local clickSound = Instance.new("Sound")
clickSound.Name = "ClickSound"
clickSound.SoundId = "rbxassetid://9119707484"
clickSound.Volume = 0.65
clickSound.Parent = gui

local function playClick()
	pcall(function()
		clickSound:Stop()
		clickSound.TimePosition = 0
		clickSound:Play()
	end)
end

-- NOTIFICACION DE BIENVENIDA

task.spawn(function()
	task.wait(0.6)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = "SUX F VR BY GEMINI",
			Text = "Interfaz lista! Usa los 3 joysticks o [V]",
			Duration = 4
		})
	end)
end)

-- PANEL PRINCIPAL

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 360, 0, 295)
main.Position = UDim2.new(0.5, -180, 0.5, -147)
main.BackgroundColor3 = Color3.fromRGB(10, 18, 13)
main.BorderSizePixel = 1
main.BorderColor3 = Color3.fromRGB(57, 255, 136)
main.Active = true
main.ZIndex = 1
main.Parent = gui

-- BARRA SUPERIOR ARRASTRABLE

local topBar = Instance.new("TextButton")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, -68, 0, 36)
topBar.Position = UDim2.new(0, 0, 0, 0)
topBar.BackgroundTransparency = 1
topBar.Text = ""
topBar.AutoButtonColor = false
topBar.Active = true
topBar.ZIndex = 2
topBar.Parent = main

local mainDragging = false
local mainDragStart
local mainStartPos

topBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		mainDragging = true
		mainDragStart = input.Position
		mainStartPos = main.Position
	end
end)

UIS.InputChanged:Connect(function(input)
	if mainDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - mainDragStart
		main.Position = UDim2.new(
			mainStartPos.X.Scale,
			mainStartPos.X.Offset + delta.X,
			mainStartPos.Y.Scale,
			mainStartPos.Y.Offset + delta.Y
		)
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		mainDragging = false
	end
end)

-- TITULO

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -70, 0, 34)
title.Position = UDim2.new(0, 10, 0, 2)
title.BackgroundTransparency = 1
title.Text = "SUX F VR BY GEMINI"
title.TextColor3 = Color3.fromRGB(57, 255, 136)
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.ZIndex = 3
title.Parent = main

-- BOTON MINIMIZAR

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 24, 0, 24)
minimizeBtn.Position = UDim2.new(1, -58, 0, 7)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
minimizeBtn.BorderSizePixel = 1
minimizeBtn.BorderColor3 = Color3.fromRGB(57, 255, 136)
minimizeBtn.Text = "-"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.TextSize = 18
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.ZIndex = 3
minimizeBtn.Parent = main

-- BOTON CERRAR

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 24, 0, 24)
closeBtn.Position = UDim2.new(1, -30, 0, 7)
closeBtn.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
closeBtn.BorderSizePixel = 1
closeBtn.BorderColor3 = Color3.fromRGB(57, 255, 136)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 14
closeBtn.Font = Enum.Font.GothamBold
closeBtn.ZIndex = 3
closeBtn.Parent = main

-- BOTON FLOTANTE MINIMIZADO

local miniBtn = Instance.new("TextButton")
miniBtn.Name = "SUX_VR_MINI"
miniBtn.Size = UDim2.new(0, 82, 0, 38)
miniBtn.Position = UDim2.new(0.5, -41, 0.5, -19)
miniBtn.BackgroundColor3 = Color3.fromRGB(10, 18, 13)
miniBtn.BorderSizePixel = 1
miniBtn.BorderColor3 = Color3.fromRGB(57, 255, 136)
miniBtn.Text = "SUX VR"
miniBtn.TextColor3 = Color3.fromRGB(57, 255, 136)
miniBtn.TextSize = 14
miniBtn.Font = Enum.Font.GothamBold
miniBtn.Visible = false
miniBtn.ZIndex = 10
miniBtn.Parent = gui

local miniDragging = false
local miniWasDragged = false
local miniDragStart
local miniStartPos
local hasSavedMiniPos = false

miniBtn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		miniDragging = true
		miniWasDragged = false
		miniDragStart = input.Position
		miniStartPos = miniBtn.Position
	end
end)

UIS.InputChanged:Connect(function(input)
	if miniDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - miniDragStart
		if math.abs(delta.X) > 4 or math.abs(delta.Y) > 4 then
			miniWasDragged = true
		end
		miniBtn.Position = UDim2.new(
			miniStartPos.X.Scale,
			miniStartPos.X.Offset + delta.X,
			miniStartPos.Y.Scale,
			miniStartPos.Y.Offset + delta.Y
		)
		hasSavedMiniPos = true
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		if miniDragging then
			miniDragging = false
			if miniWasDragged then
				task.delay(0.05, function()
					miniWasDragged = false
				end)
			end
		end
	end
end)

minimizeBtn.Activated:Connect(function()
	playClick()
	if not hasSavedMiniPos then
		miniBtn.Position = main.Position
	end
	main.Visible = false
	miniBtn.Visible = true
end)

miniBtn.Activated:Connect(function()
	if miniWasDragged then
		miniWasDragged = false
		return
	end
	playClick()
	main.Visible = true
	miniBtn.Visible = false
end)

-- ESTADO Y VARIABLES DE FAKE VR

local vrEnabled = false
local anchorBody = false
local heightOffset = 0
local savedMotors = {}

local leftTargetVec = Vector2.zero
local rightTargetVec = Vector2.zero
local headTargetVec = Vector2.zero

local leftSmoothVec = Vector2.zero
local rightSmoothVec = Vector2.zero
local headSmoothVec = Vector2.zero

local joystickUpdaters = {}

-- CREADOR DE MINI JOYSTICK SUAVE

local function createMiniJoystick(labelText, xPos, yPos, setTargetFn, getSmoothFn)
	local container = Instance.new("Frame")
	container.Size = UDim2.new(0, 106, 0, 126)
	container.Position = UDim2.new(0, xPos, 0, yPos)
	container.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
	container.BorderSizePixel = 1
	container.BorderColor3 = Color3.fromRGB(36, 130, 74)
	container.Active = true
	container.ZIndex = 2
	container.Parent = main

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 0, 20)
	lbl.Position = UDim2.new(0, 0, 0, 2)
	lbl.BackgroundTransparency = 1
	lbl.Text = labelText
	lbl.TextColor3 = Color3.fromRGB(57, 255, 136)
	lbl.TextSize = 11
	lbl.Font = Enum.Font.GothamBold
	lbl.ZIndex = 3
	lbl.Parent = container

	local padSize = 86
	local knobSize = 30
	local maxRadius = (padSize - knobSize) * 0.5

	local pad = Instance.new("Frame")
	pad.Size = UDim2.new(0, padSize, 0, padSize)
	pad.Position = UDim2.new(0.5, -padSize * 0.5, 0, 25)
	pad.BackgroundColor3 = Color3.fromRGB(10, 18, 13)
	pad.BorderSizePixel = 1
	pad.BorderColor3 = Color3.fromRGB(57, 255, 136)
	pad.ZIndex = 3
	pad.Parent = container

	local padCorner = Instance.new("UICorner")
	padCorner.CornerRadius = UDim.new(1, 0)
	padCorner.Parent = pad

	local knob = Instance.new("Frame")
	knob.Size = UDim2.new(0, knobSize, 0, knobSize)
	knob.Position = UDim2.new(0.5, -knobSize * 0.5, 0.5, -knobSize * 0.5)
	knob.BackgroundColor3 = Color3.fromRGB(57, 255, 136)
	knob.BorderSizePixel = 0
	knob.ZIndex = 4
	knob.Parent = pad

	local knobCorner = Instance.new("UICorner")
	knobCorner.CornerRadius = UDim.new(1, 0)
	knobCorner.Parent = knob

	local sensorBtn = Instance.new("TextButton")
	sensorBtn.Size = UDim2.new(1, 0, 1, 0)
	sensorBtn.Position = UDim2.new(0, 0, 0, 0)
	sensorBtn.BackgroundTransparency = 1
	sensorBtn.Text = ""
	sensorBtn.AutoButtonColor = false
	sensorBtn.Active = true
	sensorBtn.ZIndex = 5
	sensorBtn.Parent = pad

	local holding = false
	local activeInput = nil

	local function computeNormFromPos(pos2D)
		local center = pad.AbsolutePosition + (pad.AbsoluteSize * 0.5)
		local delta = pos2D - center
		if delta.Magnitude > maxRadius then
			delta = delta.Unit * maxRadius
		end
		return Vector2.new(delta.X / maxRadius, -(delta.Y / maxRadius))
	end

	local function applyVisualFromNorm(normVec)
		local offsetX = normVec.X * maxRadius
		local offsetY = -normVec.Y * maxRadius
		knob.Position = UDim2.new(0.5, offsetX - (knobSize * 0.5), 0.5, offsetY - (knobSize * 0.5))
	end

	local function resetKnob()
		holding = false
		activeInput = nil
		setTargetFn(Vector2.zero)
	end

	sensorBtn.MouseButton1Down:Connect(function()
		holding = true
		setTargetFn(computeNormFromPos(UIS:GetMouseLocation()))
	end)

	sensorBtn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			holding = true
			activeInput = input
			setTargetFn(computeNormFromPos(input.Position))
		end
	end)

	UIS.InputChanged:Connect(function(input)
		if not holding then return end
		if activeInput and input == activeInput and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			setTargetFn(computeNormFromPos(input.Position))
		elseif not activeInput and input.UserInputType == Enum.UserInputType.MouseMovement then
			setTargetFn(computeNormFromPos(input.Position))
		end
	end)

	sensorBtn.MouseButton1Up:Connect(function()
		resetKnob()
	end)

	UIS.InputEnded:Connect(function(input)
		if not holding then return end
		if activeInput and input == activeInput then
			resetKnob()
		elseif not activeInput and input.UserInputType == Enum.UserInputType.MouseButton1 then
			resetKnob()
		end
	end)

	table.insert(joystickUpdaters, function(dt)
		local current = getSmoothFn()
		local desired = Vector2.zero
		if holding then
			if activeInput and activeInput.Position then
				desired = computeNormFromPos(activeInput.Position)
			else
				desired = computeNormFromPos(UIS:GetMouseLocation())
			end
		end
		local alpha = math.clamp(dt * 18, 0, 1)
		local nextVec = current:Lerp(desired, alpha)
		applyVisualFromNorm(nextVec)
		return nextVec
	end)

	return resetKnob
end

local resetLeftKnob = createMiniJoystick(
	"MANO IZQ",
	12,
	82,
	function(v) leftTargetVec = v end,
	function() return leftSmoothVec end
)

local resetRightKnob = createMiniJoystick(
	"MANO DER",
	127,
	82,
	function(v) rightTargetVec = v end,
	function() return rightSmoothVec end
)

local resetHeadKnob = createMiniJoystick(
	"CABEZA",
	242,
	82,
	function(v) headTargetVec = v end,
	function() return headSmoothVec end
)

-- FUNCIONES DE PERSONAJE Y MOTOR6D

local function captureMotors(char)
	for _, desc in ipairs(char:GetDescendants()) do
		if desc:IsA("Motor6D") then
			if desc.Name == "Right Shoulder" or desc.Name == "Left Shoulder" or desc.Name == "Neck"
				or desc.Name == "RightShoulder" or desc.Name == "LeftShoulder"
				or desc.Name == "RightElbow" or desc.Name == "LeftElbow" then
				if not savedMotors[desc] then
					savedMotors[desc] = { C0 = desc.C0, C1 = desc.C1 }
				end
			end
		end
	end
end

local function restoreCharacter(char)
	for motor, orig in pairs(savedMotors) do
		if motor and motor.Parent then
			motor.C0 = orig.C0
			motor.C1 = orig.C1
		end
	end
	table.clear(savedMotors)

	if char then
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.Anchored = false
		end
	end
end

local function updateFakeVR(dt)
	leftSmoothVec = leftSmoothVec:Lerp(leftTargetVec, math.clamp(dt * 16, 0, 1))
	rightSmoothVec = rightSmoothVec:Lerp(rightTargetVec, math.clamp(dt * 16, 0, 1))
	headSmoothVec = headSmoothVec:Lerp(headTargetVec, math.clamp(dt * 16, 0, 1))

	if not vrEnabled then return end
	local char = player.Character
	if not char then return end

	local hrp = char:FindFirstChild("HumanoidRootPart")
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hrp or not hum or hum.Health <= 0 then return end

	if hrp.Anchored ~= anchorBody then
		hrp.Anchored = anchorBody
	end

	local blendAlpha = math.clamp(dt * 14, 0, 1)
	local leftTarget = Vector3.new(-1.25 + (leftSmoothVec.X * 1.5), 0.25 + heightOffset, -0.35 - (leftSmoothVec.Y * 1.9))
	local rightTarget = Vector3.new(1.25 + (rightSmoothVec.X * 1.5), 0.25 + heightOffset, -0.35 - (rightSmoothVec.Y * 1.9))

	-- R6
	local torso = char:FindFirstChild("Torso")
	if torso then
		local neck = torso:FindFirstChild("Neck")
		local rShoulder = torso:FindFirstChild("Right Shoulder")
		local lShoulder = torso:FindFirstChild("Left Shoulder")

		if neck and savedMotors[neck] then
			local desiredNeck = savedMotors[neck].C0 * CFrame.Angles(
				math.clamp(headSmoothVec.Y * 0.6, -0.65, 0.65),
				0,
				math.clamp(-headSmoothVec.X * 1.0, -1.0, 1.0)
			)
			neck.C0 = neck.C0:Lerp(desiredNeck, blendAlpha)
		end

		if rShoulder and savedMotors[rShoulder] then
			local desiredR = savedMotors[rShoulder].C0
			if rightSmoothVec.Magnitude > 0.03 or math.abs(heightOffset) > 0.02 then
				local shoulderOrigin = Vector3.new(1, 0.5, 0)
				local aimCF = CFrame.lookAt(shoulderOrigin, rightTarget)
				desiredR = aimCF * CFrame.Angles(0, math.pi / 2, 0) * CFrame.new(0, -0.5, 0)
			end
			rShoulder.C0 = rShoulder.C0:Lerp(desiredR, blendAlpha)
		end

		if lShoulder and savedMotors[lShoulder] then
			local desiredL = savedMotors[lShoulder].C0
			if leftSmoothVec.Magnitude > 0.03 or math.abs(heightOffset) > 0.02 then
				local shoulderOrigin = Vector3.new(-1, 0.5, 0)
				local aimCF = CFrame.lookAt(shoulderOrigin, leftTarget)
				desiredL = aimCF * CFrame.Angles(0, -math.pi / 2, 0) * CFrame.new(0, -0.5, 0)
			end
			lShoulder.C0 = lShoulder.C0:Lerp(desiredL, blendAlpha)
		end
		return
	end

	-- R15
	local head = char:FindFirstChild("Head")
	local neckR15 = head and head:FindFirstChild("Neck")
	if neckR15 and savedMotors[neckR15] then
		local desiredNeck15 = savedMotors[neckR15].C0 * CFrame.Angles(
			math.clamp(headSmoothVec.Y * 0.6, -0.65, 0.65),
			math.clamp(-headSmoothVec.X * 1.0, -1.0, 1.0),
			0
		)
		neckR15.C0 = neckR15.C0:Lerp(desiredNeck15, blendAlpha)
	end

	local rUpper = char:FindFirstChild("RightUpperArm")
	local rShoulder15 = rUpper and rUpper:FindFirstChild("RightShoulder")
	local rLower = char:FindFirstChild("RightLowerArm")
	local rElbow15 = rLower and rLower:FindFirstChild("RightElbow")

	if rShoulder15 and savedMotors[rShoulder15] then
		local desiredR15 = savedMotors[rShoulder15].C0
		local desiredElbowR = rElbow15 and savedMotors[rElbow15] and savedMotors[rElbow15].C0
		if rightSmoothVec.Magnitude > 0.03 or math.abs(heightOffset) > 0.02 then
			local origin = Vector3.new(1, 0.6, 0)
			local aimCF = CFrame.lookAt(origin, rightTarget)
			desiredR15 = CFrame.new(savedMotors[rShoulder15].C0.Position) * aimCF.Rotation * CFrame.Angles(math.pi / 2, 0, 0)
			if desiredElbowR then
				desiredElbowR = CFrame.new(savedMotors[rElbow15].C0.Position) * CFrame.Angles(-0.25, 0, 0)
			end
		end
		rShoulder15.C0 = rShoulder15.C0:Lerp(desiredR15, blendAlpha)
		if rElbow15 and desiredElbowR then
			rElbow15.C0 = rElbow15.C0:Lerp(desiredElbowR, blendAlpha)
		end
	end

	local lUpper = char:FindFirstChild("LeftUpperArm")
	local lShoulder15 = lUpper and lUpper:FindFirstChild("LeftShoulder")
	local lLower = char:FindFirstChild("LeftLowerArm")
	local lElbow15 = lLower and lLower:FindFirstChild("LeftElbow")

	if lShoulder15 and savedMotors[lShoulder15] then
		local desiredL15 = savedMotors[lShoulder15].C0
		local desiredElbowL = lElbow15 and savedMotors[lElbow15] and savedMotors[lElbow15].C0
		if leftSmoothVec.Magnitude > 0.03 or math.abs(heightOffset) > 0.02 then
			local origin = Vector3.new(-1, 0.6, 0)
			local aimCF = CFrame.lookAt(origin, leftTarget)
			desiredL15 = CFrame.new(savedMotors[lShoulder15].C0.Position) * aimCF.Rotation * CFrame.Angles(math.pi / 2, 0, 0)
			if desiredElbowL then
				desiredElbowL = CFrame.new(savedMotors[lElbow15].C0.Position) * CFrame.Angles(-0.25, 0, 0)
			end
		end
		lShoulder15.C0 = lShoulder15.C0:Lerp(desiredL15, blendAlpha)
		if lElbow15 and desiredElbowL then
			lElbow15.C0 = lElbow15.C0:Lerp(desiredElbowL, blendAlpha)
		end
	end
end

-- BOTONES SUPERIORES E INFERIORES

local toggleVrBtn = Instance.new("TextButton")
toggleVrBtn.Size = UDim2.new(0, 170, 0, 32)
toggleVrBtn.Position = UDim2.new(0, 12, 0, 42)
toggleVrBtn.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
toggleVrBtn.BorderSizePixel = 1
toggleVrBtn.BorderColor3 = Color3.fromRGB(36, 130, 74)
toggleVrBtn.Text = "VR: OFF [V]"
toggleVrBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleVrBtn.TextSize = 12
toggleVrBtn.Font = Enum.Font.GothamBold
toggleVrBtn.ZIndex = 3
toggleVrBtn.Parent = main

local anchorBtn = Instance.new("TextButton")
anchorBtn.Size = UDim2.new(0, 158, 0, 32)
anchorBtn.Position = UDim2.new(0, 190, 0, 42)
anchorBtn.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
anchorBtn.BorderSizePixel = 1
anchorBtn.BorderColor3 = Color3.fromRGB(36, 130, 74)
anchorBtn.Text = "QUIETO: OFF"
anchorBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
anchorBtn.TextSize = 12
anchorBtn.Font = Enum.Font.GothamBold
anchorBtn.ZIndex = 3
anchorBtn.Parent = main

local resetSticksBtn = Instance.new("TextButton")
resetSticksBtn.Size = UDim2.new(0, 162, 0, 30)
resetSticksBtn.Position = UDim2.new(0, 12, 0, 216)
resetSticksBtn.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
resetSticksBtn.BorderSizePixel = 1
resetSticksBtn.BorderColor3 = Color3.fromRGB(36, 130, 74)
resetSticksBtn.Text = "CENTRAR JOYSTICKS [R]"
resetSticksBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetSticksBtn.TextSize = 11
resetSticksBtn.Font = Enum.Font.GothamBold
resetSticksBtn.ZIndex = 3
resetSticksBtn.Parent = main

local heightBtn = Instance.new("TextButton")
heightBtn.Size = UDim2.new(0, 166, 0, 30)
heightBtn.Position = UDim2.new(0, 182, 0, 216)
heightBtn.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
heightBtn.BorderSizePixel = 1
heightBtn.BorderColor3 = Color3.fromRGB(36, 130, 74)
heightBtn.Text = "ALTURA: 0.0 [E / Q]"
heightBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
heightBtn.TextSize = 11
heightBtn.Font = Enum.Font.GothamBold
heightBtn.ZIndex = 3
heightBtn.Parent = main

local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(1, -24, 0, 34)
infoLabel.Position = UDim2.new(0, 12, 0, 252)
infoLabel.BackgroundTransparency = 1
infoLabel.Text = "Joysticks suaves con Lerp. Camina libre con QUIETO: OFF."
infoLabel.TextColor3 = Color3.fromRGB(130, 255, 178)
infoLabel.TextSize = 11
infoLabel.TextWrapped = true
infoLabel.Font = Enum.Font.Gotham
infoLabel.ZIndex = 3
infoLabel.Parent = main

local function updateHeightLabel()
	heightBtn.Text = string.format("ALTURA: %.1f [E / Q]", heightOffset)
end

local function resetAllSticksAndHeight()
	resetLeftKnob()
	resetRightKnob()
	resetHeadKnob()
	heightOffset = 0
	updateHeightLabel()
end

local function setFakeVR(state)
	vrEnabled = state
	toggleVrBtn.Text = vrEnabled and "VR: ON [V]" or "VR: OFF [V]"
	toggleVrBtn.BackgroundColor3 = vrEnabled
		and Color3.fromRGB(38, 165, 88)
		or Color3.fromRGB(18, 38, 26)
	toggleVrBtn.TextColor3 = vrEnabled
		and Color3.fromRGB(10, 18, 13)
		or Color3.fromRGB(255, 255, 255)

	local char = player.Character
	if vrEnabled then
		if char then
			captureMotors(char)
		end
	else
		anchorBody = false
		anchorBtn.Text = "QUIETO: OFF"
		anchorBtn.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
		anchorBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		restoreCharacter(char)
	end
end

local renderConn
renderConn = RunService.RenderStepped:Connect(function(dt)
	if not gui.Parent then
		if renderConn then
			renderConn:Disconnect()
		end
		return
	end
	if joystickUpdaters[1] then leftSmoothVec = joystickUpdaters[1](dt) end
	if joystickUpdaters[2] then rightSmoothVec = joystickUpdaters[2](dt) end
	if joystickUpdaters[3] then headSmoothVec = joystickUpdaters[3](dt) end
	updateFakeVR(dt)
end)

toggleVrBtn.Activated:Connect(function()
	playClick()
	setFakeVR(not vrEnabled)
end)

anchorBtn.Activated:Connect(function()
	playClick()
	anchorBody = not anchorBody
	anchorBtn.Text = anchorBody and "QUIETO: ON" or "QUIETO: OFF"
	anchorBtn.BackgroundColor3 = anchorBody
		and Color3.fromRGB(38, 165, 88)
		or Color3.fromRGB(18, 38, 26)
	anchorBtn.TextColor3 = anchorBody
		and Color3.fromRGB(10, 18, 13)
		or Color3.fromRGB(255, 255, 255)
end)

resetSticksBtn.Activated:Connect(function()
	playClick()
	resetAllSticksAndHeight()
end)

heightBtn.Activated:Connect(function()
	playClick()
	heightOffset = heightOffset + 0.35
	if heightOffset > 2.1 then
		heightOffset = -