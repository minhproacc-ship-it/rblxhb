--[[ 
    FIXED PANDA SYSTEM - 2026 
]]

-- 1. REQUEST FUNCTION FIX (Using multiple fallbacks)
local http_req = (curios and curios.request) or (request) or (http_request) or (syn and syn.request) or (fluxus and fluxus.request)

if not http_req then
    game.Players.LocalPlayer:Kick("Your executor is unsupported, it lacks HTTP Request capabilities!")
    return
end

local HttpService = game:GetService("HttpService")
local BaseURL = "https://new.pandadevelopment.net/api/v1"
local Client_ServiceID = "scriptshub"

-- 2. GUI SETUP (Click-optimized)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PandaAuth_Fixed"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.DisplayOrder = 999 -- Ensure it stays on top

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -75)
MainFrame.Size = UDim2.new(0, 250, 0, 150)
MainFrame.Active = true
MainFrame.Draggable = true 

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = MainFrame

local KeyInput = Instance.new("TextBox")
KeyInput.Parent = MainFrame
KeyInput.PlaceholderText = "Enter Key here..."
KeyInput.Size = UDim2.new(0.8, 0, 0, 30)
KeyInput.Position = UDim2.new(0.1, 0, 0.2, 0)
KeyInput.Text = ""
KeyInput.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
KeyInput.TextColor3 = Color3.new(1,1,1)

local CheckBtn = Instance.new("TextButton")
CheckBtn.Parent = MainFrame
CheckBtn.Text = "CHECK KEY"
CheckBtn.Size = UDim2.new(0.35, 0, 0, 30)
CheckBtn.Position = UDim2.new(0.1, 0, 0.55, 0)
CheckBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
CheckBtn.TextColor3 = Color3.new(1,1,1)

local GetKeyBtn = Instance.new("TextButton")
GetKeyBtn.Parent = MainFrame
GetKeyBtn.Text = "GET KEY"
GetKeyBtn.Size = UDim2.new(0.35, 0, 0, 30)
GetKeyBtn.Position = UDim2.new(0.55, 0, 0.55, 0)
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
GetKeyBtn.TextColor3 = Color3.new(1,1,1)

local Status = Instance.new("TextLabel")
Status.Parent = MainFrame
Status.Text = "Status: Ready"
Status.Position = UDim2.new(0, 0, 0.8, 0)
Status.Size = UDim2.new(1, 0, 0, 20)
Status.TextColor3 = Color3.new(1,1,1)
Status.BackgroundTransparency = 1

-- 3. LOGIC HANDLING
local function getHWID()
    return game:GetService("RbxAnalyticsService"):GetClientId():gsub("-", "")
end

-- FIX: Ensure Get Key button works
GetKeyBtn.MouseButton1Click:Connect(function()
    local url = "https://new.pandadevelopment.net/getkey/" .. Client_ServiceID .. "?hwid=" .. getHWID()
    
    -- Try to copy to Clipboard
    local success = pcall(function()
        if setclipboard then setclipboard(url) end
    end)
    
    if success then
        Status.Text = "Key link copied to clipboard!"
        Status.TextColor3 = Color3.new(0, 1, 1)
    else
        Status.Text = "Copy failed! Link printed to F9"
        print("Your Link: ", url)
    end
end)

-- FIX: Ensure Check Key button works
CheckBtn.MouseButton1Click:Connect(function()
    local key = KeyInput.Text
    if key == "" then Status.Text = "Please enter a Key!"; return end
    
    Status.Text = "Checking..."
    
    -- API Request
    local response = pcall(function()
        local res = http_req({
            Url = BaseURL .. "/keys/validate",
            Method = "POST",
            Headers = {["Content-Type"] = "application/json"},
            Body = HttpService:JSONEncode({
                ServiceID = Client_ServiceID,
                HWID = getHWID(),
                Key = key
            })
        })
        
        local data = HttpService:JSONDecode(res.Body)
        if data.Authenticated_Status == "Success" then
            Status.Text = "Authentication Successful!"
            Status.TextColor3 = Color3.new(0, 1, 0)
            task.wait(1)
            ScreenGui:Destroy()
            -- INSERT YOUR SCRIPT BELOW
            loadstring(game:HttpGet("https://vss.pandadevelopment.net/virtual/file/a034e4b3dc804117"))()
        else
            Status.Text = "Invalid Key!"
            Status.TextColor3 = Color3.new(1, 0, 0)
        end
    end)
    
    if not response then
        Status.Text = "Server connection error!"
        Status.TextColor3 = Color3.new(1, 0, 0)
    end
end)
