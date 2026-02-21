local Players = game:GetService(“Players”)
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService(“TweenService”)

local ScreenGui = Instance.new(“ScreenGui”)
ScreenGui.Name = “ButterHub”
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild(“PlayerGui”)

local Shadow = Instance.new(“Frame”)
Shadow.Size = UDim2.new(0, 234, 0, 174)
Shadow.Position = UDim2.new(0.5, -120, 0.5, -84)
Shadow.BackgroundColor3 = Color3.fromRGB(180, 130, 10)
Shadow.BorderSizePixel = 0
Shadow.ZIndex = 0
Shadow.Parent = ScreenGui

local ShadowCorner = Instance.new(“UICorner”)
ShadowCorner.CornerRadius = UDim.new(0, 14)
ShadowCorner.Parent = Shadow

local Frame = Instance.new(“Frame”)
Frame.Size = UDim2.new(0, 230, 0, 168)
Frame.Position = UDim2.new(0.5, -115, 0.5, -84)
Frame.BackgroundColor3 = Color3.fromRGB(255, 225, 90)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.ZIndex = 1
Frame.Parent = ScreenGui

local Corner = Instance.new(“UICorner”)
Corner.CornerRadius = UDim.new(0, 14)
Corner.Parent = Frame

local Stroke = Instance.new(“UIStroke”)
Stroke.Color = Color3.fromRGB(210, 165, 20)
Stroke.Thickness = 2.5
Stroke.Parent = Frame

local TitleBar = Instance.new(“Frame”)
TitleBar.Size = UDim2.new(1, 0, 0, 44)
TitleBar.Position = UDim2.new(0, 0, 0, 0)
TitleBar.BackgroundColor3 = Color3.fromRGB(245, 195, 40)
TitleBar.BorderSizePixel = 0
TitleBar.ZIndex = 2
TitleBar.Parent = Frame

local TitleBarCorner = Instance.new(“UICorner”)
TitleBarCorner.CornerRadius = UDim.new(0, 14)
TitleBarCorner.Parent = TitleBar

local TitleFix = Instance.new(“Frame”)
TitleFix.Size = UDim2.new(1, 0, 0, 14)
TitleFix.Position = UDim2.new(0, 0, 1, -14)
TitleFix.BackgroundColor3 = Color3.fromRGB(245, 195, 40)
TitleFix.BorderSizePixel = 0
TitleFix.ZIndex = 2
TitleFix.Parent = TitleBar

local Title = Instance.new(“TextLabel”)
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = “Butter Hub”
Title.TextColor3 = Color3.fromRGB(90, 55, 0)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.ZIndex = 3
Title.Parent = TitleBar

local Sub = Instance.new(“TextLabel”)
Sub.Size = UDim2.new(1, 0, 0, 20)
Sub.Position = UDim2.new(0, 0, 0, 48)
Sub.BackgroundTransparency = 1
Sub.Text = “Fast Leaver v2”
Sub.TextColor3 = Color3.fromRGB(160, 110, 10)
Sub.TextScaled = true
Sub.Font = Enum.Font.Gotham
Sub.ZIndex = 2
Sub.Parent = Frame

local Divider = Instance.new(“Frame”)
Divider.Size = UDim2.new(0, 190, 0, 2)
Divider.Position = UDim2.new(0.5, -95, 0, 72)
Divider.BackgroundColor3 = Color3.fromRGB(220, 170, 30)
Divider.BorderSizePixel = 0
Divider.ZIndex = 2
Divider.Parent = Frame

local DivCorner = Instance.new(“UICorner”)
DivCorner.CornerRadius = UDim.new(1, 0)
DivCorner.Parent = Divider

local LeaveBtn = Instance.new(“TextButton”)
LeaveBtn.Size = UDim2.new(0, 180, 0, 50)
LeaveBtn.Position = UDim2.new(0.5, -90, 0, 86)
LeaveBtn.BackgroundColor3 = Color3.fromRGB(220, 160, 10)
LeaveBtn.BorderSizePixel = 0
LeaveBtn.Text = “LEAVE FAST”
LeaveBtn.TextColor3 = Color3.fromRGB(60, 35, 0)
LeaveBtn.TextScaled = true
LeaveBtn.Font = Enum.Font.GothamBold
LeaveBtn.ZIndex = 2
LeaveBtn.Parent = Frame

local BtnCorner = Instance.new(“UICorner”)
BtnCorner.CornerRadius = UDim.new(0, 10)
BtnCorner.Parent = LeaveBtn

local BtnStroke = Instance.new(“UIStroke”)
BtnStroke.Color = Color3.fromRGB(170, 120, 0)
BtnStroke.Thickness = 2
BtnStroke.Parent = LeaveBtn

LeaveBtn.MouseEnter:Connect(function()
TweenService:Create(LeaveBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 200, 40)}):Play()
end)

LeaveBtn.MouseLeave:Connect(function()
TweenService:Create(LeaveBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(220, 160, 10)}):Play()
end)

LeaveBtn.MouseButton1Click:Connect(function()
LeaveBtn.Text = “Leaving…”
TweenService:Create(LeaveBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(255, 220, 60)}):Play()
task.wait(0.2)
Players.LocalPlayer:Kick(“Thanks for using Butter Hub!”)
end)
