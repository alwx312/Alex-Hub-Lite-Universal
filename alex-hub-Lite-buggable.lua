--// Alex Lite Hub FINAL PRO

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.ResetOnSpawn = false

-- OPEN BUTTON (центр справа + draggable)
local openBtn = Instance.new("TextButton", gui)
openBtn.Size = UDim2.new(0,140,0,45)
openBtn.Position = UDim2.new(1,-150,0.5,-25)
openBtn.Text = "Alex Lite"
openBtn.BackgroundColor3 = Color3.fromRGB(20,0,0)
openBtn.TextColor3 = Color3.fromRGB(255,60,60)
openBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", openBtn)

-- drag кнопки
local dragBtn = false
openBtn.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then
		dragBtn = true
	end
end)
UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then
		dragBtn = false
	end
end)
UIS.InputChanged:Connect(function(i)
	if dragBtn and i.UserInputType == Enum.UserInputType.MouseMovement then
		openBtn.Position = UDim2.new(0,i.Position.X,0,i.Position.Y)
	end
end)

-- MAIN WINDOW
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,520,0,420)
main.Position = UDim2.new(0.5,-260,0.5,-210)
main.BackgroundColor3 = Color3.fromRGB(25,0,0)
main.Visible = false
Instance.new("UICorner", main)

-- TITLE BAR
local titleBar = Instance.new("Frame", main)
titleBar.Size = UDim2.new(1,0,0,40)
titleBar.BackgroundTransparency = 1

local title = Instance.new("TextLabel", titleBar)
title.Size = UDim2.new(1,-90,1,0)
title.Position = UDim2.new(0,10,0,0)
title.Text = "Alex Lite"
title.TextColor3 = Color3.fromRGB(255,70,70)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left

-- BUTTONS
local minimize = Instance.new("TextButton", titleBar)
minimize.Size = UDim2.new(0,30,0,30)
minimize.Position = UDim2.new(1,-70,0,5)
minimize.Text = "-"
minimize.BackgroundColor3 = Color3.fromRGB(80,0,0)
minimize.TextColor3 = Color3.fromRGB(255,120,120)
Instance.new("UICorner", minimize)

local close = Instance.new("TextButton", titleBar)
close.Size = UDim2.new(0,30,0,30)
close.Position = UDim2.new(1,-35,0,5)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(120,0,0)
close.TextColor3 = Color3.fromRGB(255,120,120)
Instance.new("UICorner", close)

-- CONTENT
local content = Instance.new("Frame", main)
content.Size = UDim2.new(1,0,1,-40)
content.Position = UDim2.new(0,0,0,40)
content.BackgroundTransparency = 1

-- TOGGLE
local function toggle(name,y)
	local frame = Instance.new("Frame", content)
	frame.Size = UDim2.new(0.8,0,0,40)
	frame.Position = UDim2.new(0.1,0,y,0)
	frame.BackgroundColor3 = Color3.fromRGB(40,0,0)
	Instance.new("UICorner", frame)

	local txt = Instance.new("TextLabel", frame)
	txt.Size = UDim2.new(0.6,0,1,0)
	txt.Text = name
	txt.BackgroundTransparency = 1
	txt.TextColor3 = Color3.fromRGB(255,120,120)

	local btn = Instance.new("TextButton", frame)
	btn.Size = UDim2.new(0.3,0,0.7,0)
	btn.Position = UDim2.new(0.65,0,0.15,0)
	btn.Text = "OFF"
	btn.BackgroundColor3 = Color3.fromRGB(80,0,0)
	btn.TextColor3 = Color3.fromRGB(255,120,120)
	Instance.new("UICorner", btn)

	btn.MouseButton1Click:Connect(function()
		btn.Text = (btn.Text=="OFF" and "ON") or "OFF"
	end)

	return btn
end

local infJump = toggle("Infinite Jump",0.05)
local noclip = toggle("Noclip",0.15)
local speedT = toggle("Speed",0.25)
local flyT = toggle("Fly",0.35)
local espT = toggle("ESP",0.45)

-- SPEED SETTING
local speedValue = 16
local defaultSpeed = 16

local speedLabel = Instance.new("TextLabel", content)
speedLabel.Size = UDim2.new(0.8,0,0,30)
speedLabel.Position = UDim2.new(0.1,0,0.6,0)
speedLabel.Text = "Speed Setting: 16"
speedLabel.TextColor3 = Color3.fromRGB(255,150,150)
speedLabel.BackgroundTransparency = 1

local slider = Instance.new("Frame", content)
slider.Size = UDim2.new(0.8,0,0,10)
slider.Position = UDim2.new(0.1,0,0.7,0)
slider.BackgroundColor3 = Color3.fromRGB(100,0,0)
Instance.new("UICorner", slider)

local handle = Instance.new("Frame", slider)
handle.Size = UDim2.new(0,10,1,0)
handle.BackgroundColor3 = Color3.fromRGB(255,80,80)
Instance.new("UICorner", handle)

local dragging = false

handle.InputBegan:Connect(function(i)
	if i.UserInputType==Enum.UserInputType.MouseButton1 then dragging=true end
end)
UIS.InputEnded:Connect(function(i)
	if i.UserInputType==Enum.UserInputType.MouseButton1 then dragging=false end
end)
UIS.InputChanged:Connect(function(i)
	if dragging then
		local pos = math.clamp(i.Position.X - slider.AbsolutePosition.X,0,slider.AbsoluteSize.X)
		handle.Position = UDim2.new(0,pos,0,0)

		speedValue = math.floor(16 + (pos/slider.AbsoluteSize.X)*100)
		speedLabel.Text = "Speed Setting: "..speedValue

		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum and speedT.Text=="ON" then
			hum.WalkSpeed = speedValue
		end
	end
end)

-- SPEED APPLY
speedT.MouseButton1Click:Connect(function()
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		if speedT.Text=="ON" then
			hum.WalkSpeed = speedValue
		else
			hum.WalkSpeed = defaultSpeed
		end
	end
end)

-- INF JUMP
UIS.InputBegan:Connect(function(input,gpe)
	if not gpe and infJump.Text=="ON" and input.KeyCode==Enum.KeyCode.Space then
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

-- NOCLIP
RunService.Stepped:Connect(function()
	if player.Character then
		for _,v in pairs(player.Character:GetDescendants()) do
			if v:IsA("BasePart") then
				v.CanCollide = noclip.Text ~= "ON"
			end
		end
	end
end)

-- FLY
local flying=false
local bv

flyT.MouseButton1Click:Connect(function()
	flying = not flying
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	if flying then
		bv = Instance.new("BodyVelocity",hrp)
		bv.MaxForce = Vector3.new(1e5,1e5,1e5)
	else
		if bv then bv:Destroy() end
	end
end)

RunService.RenderStepped:Connect(function()
	if flying and bv then
		local dir = Vector3.zero
		local cam = workspace.CurrentCamera

		if UIS:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
		if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir -= Vector3.new(0,1,0) end

		bv.Velocity = dir * 60
	end
end)

-- ESP FULL FIX
local espObjects = {}

local function clearESP()
	for _,v in pairs(espObjects) do
		for _,obj in pairs(v) do obj:Destroy() end
	end
	espObjects = {}
end

local function addESP(plr)
	if plr == player then return end

	local function apply(char)
		if not espT or espT.Text ~= "ON" then return end
		if not char:FindFirstChild("Head") then return end

		local h = Instance.new("Highlight")
		h.FillTransparency = 1
		h.OutlineColor = Color3.new(1,1,1)
		h.Parent = char

		local bill = Instance.new("BillboardGui")
		bill.Adornee = char.Head
		bill.Size = UDim2.new(0,100,0,20)
		bill.AlwaysOnTop = true

		local txt = Instance.new("TextLabel", bill)
		txt.Size = UDim2.new(1,0,1,0)
		txt.BackgroundTransparency = 1
		txt.Text = plr.Name
		txt.TextColor3 = Color3.new(1,1,1)
		txt.TextScaled = true

		bill.Parent = char

		espObjects[plr] = {h,bill}
	end

	if plr.Character then apply(plr.Character) end
	plr.CharacterAdded:Connect(function(c)
		task.wait(1)
		apply(c)
	end)
end

espT.MouseButton1Click:Connect(function()
	if espT.Text=="ON" then
		for _,p in pairs(Players:GetPlayers()) do addESP(p) end
	else
		clearESP()
	end
end)

-- OPEN/CLOSE
openBtn.MouseButton1Click:Connect(function()
	main.Visible = not main.Visible
end)

close.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

-- MINIMIZE (ТОЛЬКО ЗАГОЛОВОК)
local minimized = false
minimize.MouseButton1Click:Connect(function()
	minimized = not minimized
	if minimized then
		content.Visible = false
		main.Size = UDim2.new(0,520,0,40)
		minimize.Text = "+"
	else
		content.Visible = true
		main.Size = UDim2.new(0,520,0,420)
		minimize.Text = "-"
	end
end)

-- DRAG WINDOW
local drag = false
titleBar.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = true end
end)
UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
end)
UIS.InputChanged:Connect(function(i)
	if drag and i.UserInputType == Enum.UserInputType.MouseMovement then
		main.Position = UDim2.new(0,i.Position.X,0,i.Position.Y)
	end
end)