--// LuisGUI - Mobile Edition
--// LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-------------------------------------------------
-- GUI
-------------------------------------------------

local gui = Instance.new("ScreenGui")
gui.Name = "luisgui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0,420,0,320)
main.Position = UDim2.new(0.5,-210,0.5,-160)
main.BackgroundColor3 = Color3.fromRGB(0,0,0)
main.BorderColor3 = Color3.fromRGB(255,255,255)
main.BorderSizePixel = 2
main.Active = true
main.Draggable = true
main.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,35)
title.BackgroundColor3 = Color3.fromRGB(10,10,10)
title.BorderColor3 = Color3.fromRGB(255,255,255)
title.BorderSizePixel = 2
title.Text = "LUISGUI"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.Code
title.TextSize = 24
title.Parent = main

-------------------------------------------------
-- CLOSE / MINIMIZE
-------------------------------------------------

local close = Instance.new("TextButton")
close.Size = UDim2.new(0,35,0,35)
close.Position = UDim2.new(1,-35,0,0)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(20,20,20)
close.BorderColor3 = Color3.fromRGB(255,255,255)
close.TextColor3 = Color3.fromRGB(255,255,255)
close.Font = Enum.Font.Code
close.TextSize = 22
close.Parent = title

local mini = Instance.new("TextButton")
mini.Size = UDim2.new(0,35,0,35)
mini.Position = UDim2.new(1,-70,0,0)
mini.Text = "-"
mini.BackgroundColor3 = Color3.fromRGB(20,20,20)
mini.BorderColor3 = Color3.fromRGB(255,255,255)
mini.TextColor3 = Color3.fromRGB(255,255,255)
mini.Font = Enum.Font.Code
mini.TextSize = 22
mini.Parent = title

close.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

local minimized = false

mini.MouseButton1Click:Connect(function()

	minimized = not minimized

	for _,v in pairs(main:GetChildren()) do
		if v:IsA("TextButton") and v ~= close and v ~= mini then
			v.Visible = not minimized
		end
	end

	if minimized then
		main.Size = UDim2.new(0,420,0,35)
	else
		main.Size = UDim2.new(0,420,0,320)
	end
end)

-------------------------------------------------
-- CREATE BUTTON
-------------------------------------------------

local function createButton(name,x,y)

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0,180,0,55)
	btn.Position = UDim2.new(0,x,0,y)
	btn.BackgroundColor3 = Color3.fromRGB(15,15,15)
	btn.BorderColor3 = Color3.fromRGB(255,255,255)
	btn.BorderSizePixel = 2
	btn.Text = name
	btn.TextColor3 = Color3.fromRGB(255,255,255)
	btn.Font = Enum.Font.Code
	btn.TextSize = 22
	btn.Parent = main

	return btn
end

-------------------------------------------------
-- BUTTONS
-------------------------------------------------

local flyBtn = createButton("FLY",20,60)
local noclipBtn = createButton("NOCLIP",220,60)

local platformBtn = createButton("PLATFORM",20,140)
local fireBtn = createButton("FIRE",220,140)

local auraBtn = createButton("AURA",120,220)

-------------------------------------------------
-- MOBILE FLY BUTTONS
-------------------------------------------------

local upBtn = Instance.new("TextButton")
upBtn.Size = UDim2.new(0,70,0,70)
upBtn.Position = UDim2.new(1,-90,1,-180)
upBtn.Text = "↑"
upBtn.Visible = false
upBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
upBtn.BorderColor3 = Color3.fromRGB(255,255,255)
upBtn.TextColor3 = Color3.fromRGB(255,255,255)
upBtn.TextSize = 35
upBtn.Parent = gui

local downBtn = Instance.new("TextButton")
downBtn.Size = UDim2.new(0,70,0,70)
downBtn.Position = UDim2.new(1,-90,1,-100)
downBtn.Text = "↓"
downBtn.Visible = false
downBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
downBtn.BorderColor3 = Color3.fromRGB(255,255,255)
downBtn.TextColor3 = Color3.fromRGB(255,255,255)
downBtn.TextSize = 35
downBtn.Parent = gui

-------------------------------------------------
-- FLY
-------------------------------------------------

local flying = false
local flyUp = false
local flyDown = false

flyBtn.MouseButton1Click:Connect(function()

	flying = not flying

	local char = player.Character
	if not char then return end

	local hrp = char:FindFirstChild("HumanoidRootPart")
	local hum = char:FindFirstChildOfClass("Humanoid")

	if flying then

		upBtn.Visible = true
		downBtn.Visible = true

		hum.PlatformStand = true

		RunService:BindToRenderStep("MobileFly",0,function()

			local cam = workspace.CurrentCamera
			local move = Vector3.zero

			move += hum.MoveDirection * 90

			if flyUp then
				move += Vector3.new(0,70,0)
			end

			if flyDown then
				move -= Vector3.new(0,70,0)
			end

			hrp.Velocity = move

			if move.Magnitude > 0 then
				hrp.CFrame = CFrame.new(hrp.Position, hrp.Position + cam.CFrame.LookVector)
			end
		end)

	else

		upBtn.Visible = false
		downBtn.Visible = false

		RunService:UnbindFromRenderStep("MobileFly")

		hum.PlatformStand = false
		hrp.Velocity = Vector3.zero
	end
end)

upBtn.MouseButton1Down:Connect(function()
	flyUp = true
end)

upBtn.MouseButton1Up:Connect(function()
	flyUp = false
end)

downBtn.MouseButton1Down:Connect(function()
	flyDown = true
end)

downBtn.MouseButton1Up:Connect(function()
	flyDown = false
end)

-------------------------------------------------
-- NOCLIP
-------------------------------------------------

local noclip = false

noclipBtn.MouseButton1Click:Connect(function()
	noclip = not noclip
end)

RunService.Stepped:Connect(function()

	if noclip and player.Character then

		for _,v in pairs(player.Character:GetDescendants()) do
			if v:IsA("BasePart") then
				v.CanCollide = false
			end
		end
	end
end)

-------------------------------------------------
-- ANTI FLING
-------------------------------------------------

RunService.Stepped:Connect(function()

	local char = player.Character
	if not char then return end

	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	for _,v in pairs(char:GetDescendants()) do
		if v:IsA("BasePart") then
			v.CanCollide = false
		end
	end

	hrp.AssemblyAngularVelocity = Vector3.zero

	if hrp.AssemblyLinearVelocity.Magnitude > 120 then
		hrp.AssemblyLinearVelocity = Vector3.zero
	end
end)

-------------------------------------------------
-- PLATFORM
-------------------------------------------------

local platformEnabled = false
local platform

platformBtn.MouseButton1Click:Connect(function()

	platformEnabled = not platformEnabled

	if platformEnabled then

		platform = Instance.new("Part")
		platform.Name = "LuisPlatform"
		platform.Size = Vector3.new(10,1,10)
		platform.Anchored = true
		platform.CanCollide = true
		platform.Material = Enum.Material.Neon
		platform.Color = Color3.fromRGB(255,255,255)
		platform.Transparency = 0.1
		platform.Parent = workspace

		RunService:BindToRenderStep("PlatformFollow",0,function()

			local char = player.Character

			if char and char:FindFirstChild("HumanoidRootPart") then

				local hrp = char.HumanoidRootPart

				platform.Position = hrp.Position - Vector3.new(0,4,0)
			end
		end)

	else

		RunService:UnbindFromRenderStep("PlatformFollow")

		if platform then
			platform:Destroy()
			platform = nil
		end
	end
end)

-------------------------------------------------
-- FIRE
-------------------------------------------------

fireBtn.MouseButton1Click:Connect(function()

	for _,plr in pairs(Players:GetPlayers()) do

		if plr ~= player then

			local char = plr.Character

			if char then

				local hrp = char:FindFirstChild("HumanoidRootPart")

				if hrp and not hrp:FindFirstChild("OrangeFire") then

					local fire = Instance.new("Fire")
					fire.Name = "OrangeFire"
					fire.Color = Color3.fromRGB(255,120,0)
					fire.SecondaryColor = Color3.fromRGB(255,170,0)
					fire.Size = 10
					fire.Heat = 15
					fire.Parent = hrp
				end
			end
		end
	end
end)

-------------------------------------------------
-- AURA
-------------------------------------------------

local auraEnabled = false
local aura1
local aura2

auraBtn.MouseButton1Click:Connect(function()

	auraEnabled = not auraEnabled

	local char = player.Character
	if not char then return end

	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	if auraEnabled then

		aura1 = Instance.new("Fire")
		aura1.Color = Color3.fromRGB(255,255,255)
		aura1.SecondaryColor = Color3.fromRGB(0,0,0)
		aura1.Size = 8
		aura1.Heat = 0
		aura1.Parent = hrp

		aura2 = Instance.new("ParticleEmitter")
		aura2.Texture = "rbxasset://textures/particles/smoke_main.dds"
		aura2.Color = ColorSequence.new{
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255,255,255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(0,0,0))
		}

		aura2.Rate = 20
		aura2.Speed = NumberRange.new(1,3)
		aura2.Parent = hrp

	else

		if aura1 then aura1:Destroy() end
		if aura2 then aura2:Destroy() end
	end
end)
