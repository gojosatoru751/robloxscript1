local WebGetKey = "https://gojosatoru751.github.io/robloxscript1/"

local AdminIDs = {
    [123456789] = true,
}
local KeyAdmin = "ADMIN-GOJO-9999"

local function ChayScriptChinh()
    -- DÁN CODE SCRIPT CHÍNH CỦA BẠN VÀO ĐÂY
    
end

local LocalPlayer = game:GetService("Players").LocalPlayer
if LocalPlayer and AdminIDs[LocalPlayer.UserId] then
    ChayScriptChinh()
    return
end

local function LayMaMay()
    local success, clientId = pcall(function()
        return game:GetService("RbxAnalyticsService"):GetClientId()
    end)
    if success and clientId then
        return string.sub(string.gsub(clientId, "-", ""), 1, 12)
    else
        return "USR" .. tostring(LocalPlayer.UserId)
    end
end

local HWID_MayNay = LayMaMay()

local function LayKeyChuan()
    local timeUTC = os.date("!*t")
    local ngay = timeUTC.day
    local thang = timeUTC.month
    local nam = timeUTC.year
    
    local tongKyTu = 0
    for i = 1, #HWID_MayNay do
        tongKyTu = tongKyTu + (string.byte(HWID_MayNay, i) * i)
    end
    
    local maSo = (ngay * 731) + (thang * 842) + nam + tongKyTu + 2026
    return "HWID-" .. tostring(maSo) .. "-VIP"
end

local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local SubTitle = Instance.new("TextLabel")
local TextBox = Instance.new("TextBox")
local CheckBtn = Instance.new("TextButton")
local GetKeyBtn = Instance.new("TextButton")

ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Frame.Position = UDim2.new(0.5, -150, 0.5, -95)
Frame.Size = UDim2.new(0, 300, 0, 190)
Frame.Active = true
Frame.Draggable = true
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 10)

Title.Parent = Frame
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(1, 0, 0, 35)
Title.Font = Enum.Font.GothamBold
Title.Text = "HỆ THỐNG KEY HWID"
Title.TextColor3 = Color3.fromRGB(255, 71, 87)
Title.TextSize = 18

SubTitle.Parent = Frame
SubTitle.BackgroundTransparency = 1
SubTitle.Position = UDim2.new(0, 0, 0, 28)
SubTitle.Size = UDim2.new(1, 0, 0, 20)
SubTitle.Font = Enum.Font.Code
SubTitle.Text = "ID Máy: " .. HWID_MayNay
SubTitle.TextColor3 = Color3.fromRGB(112, 161, 255)
SubTitle.TextSize = 12

TextBox.Parent = Frame
TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
TextBox.Position = UDim2.new(0.1, 0, 0.32, 0)
TextBox.Size = UDim2.new(0.8, 0, 0, 35)
TextBox.Font = Enum.Font.Gotham
TextBox.PlaceholderText = "Dán Key của máy bạn vào đây..."
TextBox.Text = ""
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.TextSize = 14
Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0, 6)

GetKeyBtn.Parent = Frame
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
GetKeyBtn.Position = UDim2.new(0.1, 0, 0.64, 0)
GetKeyBtn.Size = UDim2.new(0.38, 0, 0, 35)
GetKeyBtn.Font = Enum.Font.GothamBold
GetKeyBtn.Text = "Get Key"
GetKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
GetKeyBtn.TextSize = 14
Instance.new("UICorner", GetKeyBtn).CornerRadius = UDim.new(0, 6)

CheckBtn.Parent = Frame
CheckBtn.BackgroundColor3 = Color3.fromRGB(46, 213, 115)
CheckBtn.Position = UDim2.new(0.52, 0, 0.64, 0)
CheckBtn.Size = UDim2.new(0.38, 0, 0, 35)
CheckBtn.Font = Enum.Font.GothamBold
CheckBtn.Text = "Kiểm Tra"
CheckBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
CheckBtn.TextSize = 14
Instance.new("UICorner", CheckBtn).CornerRadius = UDim.new(0, 6)

GetKeyBtn.MouseButton1Click:Connect(function()
    local fullLink = WebGetKey .. "?hwid=" .. HWID_MayNay
    if setclipboard then
        setclipboard(fullLink)
        GetKeyBtn.Text = "Đã Copy Link!"
        task.wait(2)
        GetKeyBtn.Text = "Get Key"
    else
        TextBox.Text = fullLink
    end
end)

CheckBtn.MouseButton1Click:Connect(function()
    if TextBox.Text == LayKeyChuan() or TextBox.Text == KeyAdmin then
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
