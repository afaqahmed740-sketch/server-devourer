-- Server Devourer (Visual Only)
-- By jnxy

local UIS = game:GetService("UserInputService")

if game.CoreGui:FindFirstChild("ServerDevourerGUI") then
	game.CoreGui.ServerDevourerGUI:Destroy()
end

local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "ServerDevourerGUI"
gui.ResetOnSpawn = false

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,320,0,320)
main.Position = UDim2.new(0.5,-160,0.5,-160)
main.BackgroundColor3 = Color3.fromRGB(15,15,30)
main.Active = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0,14)
Instance.new("UIStroke", main).Color = Color3.fromRGB(0,200,255)

-- Drag (mobile)
local dragging, start, pos
main.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		start = i.Position
		pos = main.Position
	end
end)
UIS.InputChanged:Connect(function(i)
	if dragging and i.UserInputType == Enum.UserInputType.Touch then
		local d = i.Position - start
		main.Position = UDim2.new(pos.X.Scale,pos.X.Offset+d.X,pos.Y.Scale,pos.Y.Offset+d.Y)
	end
end)
UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

-- Title bar
local bar = Instance.new("Frame", main)
bar.Size = UDim2.new(1,0,0,50)
bar.BackgroundColor3 = Color3.fromRGB(30,30,60)
Instance.new("UICorner", bar).CornerRadius = UDim.new(0,14)

local title = Instance.new("TextLabel", bar)
title.Size = UDim2.new(1,-90,1,0)
title.Position = UDim2.new(0,10,0,0)
title.BackgroundTransparency = 1
title.Text = "Server Devourer\nBy jnxy"
title.TextColor3 = Color3.fromRGB(0,200,255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold

local close = Instance.new("TextButton", bar)
close.Size = UDim2.new(0,40,0,40)
close.Position = UDim2.new(1,-45,0,5)
close.Text = "X"
close.TextScaled = true
close.BackgroundColor3 = Color3.fromRGB(150,0,0)
Instance.new("UICorner", close)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

local content = Instance.new("Frame", main)
content.Position = UDim2.new(0,0,0,55)
content.Size = UDim2.new(1,0,1,-55)
content.BackgroundTransparency = 1

local function toggle(text,y)
	local b = Instance.new("TextButton", content)
	b.Size = UDim2.new(0.85,0,0,42)
	b.Position = UDim2.new(0.075,0,y,0)
	b.Text = text..": OFF"
	b.TextScaled = true
	b.BackgroundColor3 = Color3.fromRGB(140,0,0)
	Instance.new("UICorner", b)
	local s = Instance.new("UIStroke", b)
	s.Color = Color3.fromRGB(255,0,0)
	local on = false
	b.MouseButton1Click:Connect(function()
		on = not on
		b.Text = text..(on and ": ON" or ": OFF")
		b.BackgroundColor3 = on and Color3.fromRGB(0,160,0) or Color3.fromRGB(140,0,0)
		s.Color = on and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,0,0)
	end)
end

toggle("Lag",0.05)
toggle("X-Ray",0.22)

local box = Instance.new("TextBox", content)
box.Size = UDim2.new(0.85,0,0,36)
box.Position = UDim2.new(0.075,0,0.42,0)
box.PlaceholderText = "Username"
box.TextScaled = true
box.BackgroundColor3 = Color3.fromRGB(25,25,50)
box.TextColor3 = Color3.fromRGB(0,200,255)
Instance.new("UICorner", box)

toggle("Spam",0.62)

