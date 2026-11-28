local WebGetKey = "https://gojosatoru751.github.io/robloxscript1/"

local function LayKeyChuan()
    local timeUTC = os.date("!*t")
    local ngay = timeUTC.day
    local thang = timeUTC.month
    local nam = timeUTC.year
    
    local maSo = (ngay * 123) + (thang * 456) + nam + 999
    return "KEY-" .. tostring(maSo) .. "-VIP"
end

local function ChayScriptChinh()
    -- DÁN CODE SCRIPT CHÍNH CỦA BẠN VÀO DƯỚI DÒNG NÀY
    loadstring(game:HttpGet("https://raw.githubusercontent.com/kazzzmo/nani/refs/heads/main/NightMainBF.lua"))()
end

local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local TextBox = Instance.new("TextBox")
local CheckBtn = Instance.new("TextButton")
local GetKeyBtn = Instance.new("TextButton")

ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Frame.Position = UDim2.new(0.5, -150, 0.5, -90)
Frame.Size = UDim2.new(0, 300, 0, 180)
Frame.Active = true
Frame.Draggable = true

local UICorner = Instance.new("UICorner", Frame)
UICorner.CornerRadius = UDim.new(0, 10)

Title.Parent = Frame
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Font = Enum.Font.GothamBold
Title.Text = "HỆ THỐNG KEY SCRIPT"
Title.TextColor3 = Color3.fromRGB(255, 71, 87)
Title.TextSize = 18

TextBox.Parent = Frame
TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
TextBox.Position = UDim2.new(0.1, 0, 0.3, 0)
TextBox.Size = UDim2.new(0.8, 0, 0, 35)
TextBox.Font = Enum.Font.Gotham
TextBox.PlaceholderText = "Dán Key vào đây..."
TextBox.Text = ""
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.TextSize = 14
Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0, 6)

GetKeyBtn.Parent = Frame
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
GetKeyBtn.Position = UDim2.new(0.1, 0, 0.62, 0)
GetKeyBtn.Size = UDim2.new(0.38, 0, 0, 35)
GetKeyBtn.Font = Enum.Font.GothamBold
GetKeyBtn.Text = "Get Key"
GetKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
GetKeyBtn.TextSize = 14
Instance.new("UICorner", GetKeyBtn).CornerRadius = UDim.new(0, 6)

CheckBtn.Parent = Frame
CheckBtn.BackgroundColor3 = Color3.fromRGB(46, 213, 115)
CheckBtn.Position = UDim2.new(0.52, 0, 0.62, 0)
CheckBtn.Size = UDim2.new(0.38, 0, 0, 35)
CheckBtn.Font = Enum.Font.GothamBold
CheckBtn.Text = "Kiểm Tra"
CheckBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
CheckBtn.TextSize = 14
Instance.new("UICorner", CheckBtn).CornerRadius = UDim.new(0, 6)

GetKeyBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(WebGetKey)
        GetKeyBtn.Text = "Đã Copy Link!"
        task.wait(2)
        GetKeyBtn.Text = "Get Key"
    else
        TextBox.Text = WebGetKey
    end
end)

CheckBtn.MouseButton1Click:Connect(function()
    if TextBox.Text == LayKeyChuan() then
        CheckBtn.Text = "Thành Công!"
        task.wait(0.5)
        ScreenGui:Destroy()
        ChayScriptChinh()
    else
        CheckBtn.Text = "Sai Key!"
        TextBox.Text = ""
        task.wait(1.5)
        CheckBtn.Text = "Kiểm Tra"
    end
end)
