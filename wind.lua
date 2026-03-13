-- Wind UI Owner Panel V2

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera

-- GUI
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "WindOwnerPanel"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,300,0,350)
frame.Position = UDim2.new(0.5,-150,0.5,-175)
frame.BackgroundColor3 = Color3.fromRGB(30,30,40)
frame.BackgroundTransparency = 0.15
frame.Active = true
frame.Draggable = true

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,40)
title.Text = "🌬️ Wind Owner Panel V2"
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 20

-- Button creator
function makeButton(name,pos,callback)

local b = Instance.new("TextButton",frame)
b.Size = UDim2.new(0.9,0,0,35)
b.Position = UDim2.new(0.05,0,0,pos)
b.BackgroundColor3 = Color3.fromRGB(45,45,60)
b.TextColor3 = Color3.new(1,1,1)
b.Font = Enum.Font.Gotham
b.TextSize = 16
b.Text = name

b.MouseButton1Click:Connect(callback)

end

-- Fly
makeButton("Fly",50,function()

local char = LocalPlayer.Character
local hrp = char:WaitForChild("HumanoidRootPart")

local bv = Instance.new("BodyVelocity",hrp)
bv.MaxForce = Vector3.new(999999,999999,999999)

game:GetService("RunService").RenderStepped:Connect(function()

bv.Velocity = Camera.CFrame
