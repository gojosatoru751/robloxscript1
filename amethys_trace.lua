-- Behaviour trace of a Unknown obfuscator script
-- NOTE: reconstructed from observed behaviour; branches that were not taken
--       during the trace are missing and conditions are only noted in comments.
-- run status: finished
-- 78 statements recorded in 0.02s
-- URLs requested:
--   https://raw.githubusercontent.com/bloxfruitsnokey/Redz/refs/heads/main/Amethyst/v5.luau

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local hui = gethui()
local RedzLanguageSwitch = Instance.new("ScreenGui")
RedzLanguageSwitch.Name = "RedzLanguageSwitch"
RedzLanguageSwitch.ResetOnSpawn = false
RedzLanguageSwitch.DisplayOrder = 10000
RedzLanguageSwitch.Parent = hui
local Frame = Instance.new("Frame", RedzLanguageSwitch)
Frame.Size = UDim2.fromOffset(156, 34)
Frame.Position = UDim2.new(0.5, -78, 0, 8)
Frame.BackgroundColor3 = Color3.fromRGB(23, 24, 32)
Frame.BorderSizePixel = 0
local UICorner = Instance.new("UICorner", Frame)
UICorner.CornerRadius = UDim.new(0, 17)
local TextButton = Instance.new("TextButton", Frame)
TextButton.Size = UDim2.fromOffset(70, 28)
TextButton.Position = UDim2.fromOffset(5, 3)
TextButton.Text = "VI • Việt"
TextButton.TextSize = 13
TextButton.Font = Enum.Font.GothamBold
TextButton.TextColor3 = Color3.new(1, 1, 1)
TextButton.BorderSizePixel = 0
local UICorner2 = Instance.new("UICorner", TextButton)
UICorner2.CornerRadius = UDim.new(0, 14)
local TextButton2 = Instance.new("TextButton", Frame)
TextButton2.Size = UDim2.fromOffset(70, 28)
TextButton2.Position = UDim2.fromOffset(81, 3)
TextButton2.Text = "EN • Anh"
TextButton2.TextSize = 13
TextButton2.Font = Enum.Font.GothamBold
TextButton2.TextColor3 = Color3.new(1, 1, 1)
TextButton2.BorderSizePixel = 0
local UICorner3 = Instance.new("UICorner", TextButton2)
UICorner3.CornerRadius = UDim.new(0, 14)

local connection = TextButton.Activated:Connect(function(inputObject, clickCount)
	TextButton.BackgroundColor3 = Color3.fromRGB(85, 88, 220)
	TextButton2.BackgroundColor3 = Color3.fromRGB(40, 41, 48)
end)

local connection2 = TextButton2.Activated:Connect(function(inputObject2, clickCount2)
	TextButton.BackgroundColor3 = Color3.fromRGB(40, 41, 48)
	TextButton2.BackgroundColor3 = Color3.fromRGB(85, 88, 220)
end)

TextButton.BackgroundColor3 = Color3.fromRGB(85, 88, 220)
TextButton2.BackgroundColor3 = Color3.fromRGB(40, 41, 48)

local connection3 = PlayerGui.DescendantAdded:Connect(function(descendant)
	task.defer(function()
	end)
end)

local descendants = PlayerGui:GetDescendants()

for i, v in ipairs(descendants) do
	local result = v.Text:lower()
	result:find("amethyst", 1, true)
	local ScreenGui2 = v:FindFirstAncestorWhichIsA("ScreenGui")
	local descendants2 = ScreenGui2:GetDescendants()

	for i2, v2 in ipairs(descendants2) do
	end

	local connection4 = ScreenGui2.DescendantAdded:Connect(function(descendant2)
	end)
end

local connection5 = CoreGui.DescendantAdded:Connect(function(descendant3)
	task.defer(function()
	end)
end)

local descendants3 = CoreGui:GetDescendants()

for i3, v3 in ipairs(descendants3) do
	local result2 = v3.Text:lower()
	result2:find("amethyst", 1, true)
	local ScreenGui3 = v3:FindFirstAncestorWhichIsA("ScreenGui")
	local descendants4 = ScreenGui3:GetDescendants()

	for i4, v4 in ipairs(descendants4) do
	end

	local connection6 = ScreenGui3.DescendantAdded:Connect(function(descendant4)
	end)
end

local connection7 = hui.DescendantAdded:Connect(function(descendant5)
	task.defer(function()
	end)
end)

hui:GetDescendants()

getgenv().RedzTranslationCleanup = function()
	connection:Disconnect()
	connection2:Disconnect()
	connection3:Disconnect()
	connection4:Disconnect()
	connection5:Disconnect()
	connection6:Disconnect()
	connection7:Disconnect()
	RedzLanguageSwitch:Destroy()
end

local response = game:HttpGet("https://raw.githubusercontent.com/bloxfruitsnokey/Redz/refs/heads/main/Amethyst/v5.luau")
loadstring(response)()
