--[[
    REGrabber 0.2b - GUI Display Version
    Originally by bang1338
    Modified to display data locally instead of sending to Discord
]]--

-- Collect data from APIs
local IPv4 = game:HttpGet("https://api.ipify.org") -- IPv4
local IPv6 = game:HttpGet("https://api64.ipify.org") -- IPv6
local HTTPbin = game:HttpGet("https://httpbin.org/get") -- HTTP client info
local GeoPlug = game:HttpGet("http://www.geoplugin.net/json.gp?ip="..IPv4) -- Location info

-- Get player info
local LocalPlayer = game:GetService("Players").LocalPlayer
local AccountAge = LocalPlayer.AccountAge
local MembershipType = string.sub(tostring(LocalPlayer.MembershipType), 21)
local UserId = LocalPlayer.UserId
local PlayerName = LocalPlayer.Name
local DisplayName = LocalPlayer.DisplayName
local PlaceID = game.PlaceId

-- Get timestamp
local LogTime = os.date('!%Y-%m-%d-%H:%M:%S GMT+0')
local rver = "Version 0.2b"

-- Identify executor
function identifyexploit()
   local ieSuccess, ieResult = pcall(identifyexecutor)
   if ieSuccess then return ieResult end
   return (SENTINEL_LOADED and "Sentinel") or (XPROTECT and "SirHurt") or (PROTOSMASHER_LOADED and "Protosmasher")
end

-- Create GUI to display collected data
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Main GUI container
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "InfoGui"
screenGui.Parent = playerGui

-- Main frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 450, 0, 550)
frame.Position = UDim2.new(0.5, -225, 0.5, -275)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.BackgroundTransparency = 0
frame.BorderSize = 1
frame.BorderColor3 = Color3.fromRGB(100, 100, 100)
frame.Parent = screenGui

-- Title bar
local titleBar = Instance.new("TextLabel")
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.Position = UDim2.new(0, 0, 0, 0)
titleBar.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
titleBar.Text = "REGrabber " .. rver .. " - Data Viewer"
titleBar.TextColor3 = Color3.fromRGB(255, 255, 255)
titleBar.TextScaled = true
titleBar.Parent = frame

-- Scrolling frame for data
local scrollingFrame = Instance.new("ScrollingFrame")
scrollingFrame.Size = UDim2.new(1, -10, 1, -80)
scrollingFrame.Position = UDim2.new(0, 5, 0, 35)
scrollingFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
scrollingFrame.BorderSize = 0
scrollingFrame.ScrollBarThickness = 8
scrollingFrame.Parent = frame

-- Text label inside scrolling frame
local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(1, -10, 0, 100)
infoLabel.Position = UDim2.new(0, 5, 0, 5)
infoLabel.BackgroundTransparency = 1
infoLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
infoLabel.TextSize = 13
infoLabel.TextXAlignment = Enum.TextXAlignment.Left
infoLabel.TextYAlignment = Enum.TextYAlignment.Top
infoLabel.TextWrapped = true
infoLabel.Parent = scrollingFrame

-- Build display text from collected data
local DisplayText = string.rep("=", 40) .. "\n"
DisplayText = DisplayText .. "         REGRABBER DATA\n"
DisplayText = DisplayText .. string.rep("=", 40) .. "\n\n"

DisplayText = DisplayText .. "=== ACCOUNT INFO ===\n"
DisplayText = DisplayText .. "Username:      " .. PlayerName .. "\n"
DisplayText = DisplayText .. "Display Name:  " .. DisplayName .. "\n"
DisplayText = DisplayText .. "User ID:       " .. UserId .. "\n"
DisplayText = DisplayText .. "Account Age:   " .. AccountAge .. " days\n"
DisplayText = DisplayText .. "Membership:    " .. MembershipType .. "\n"
DisplayText = DisplayText .. "Place ID:      " .. PlaceID .. "\n"
DisplayText = DisplayText .. "Executor:      " .. identifyexploit() .. "\n"
DisplayText = DisplayText .. "Log Time:      " .. LogTime .. "\n\n"

DisplayText = DisplayText .. "=== NETWORK INFO ===\n"
DisplayText = DisplayText .. "IPv4 Address:  " .. IPv4 .. "\n"
DisplayText = DisplayText .. "IPv6 Address:  " .. IPv6 .. "\n\n"

DisplayText = DisplayText .. "=== LOCATION INFO ===\n"
-- Try to parse and format location data nicely
local success, locationTable = pcall(function()
    return game:GetService("HttpService"):JSONDecode(GeoPlug)
end)
if success and locationTable then
    DisplayText = DisplayText .. "Country:       " .. (locationTable.geoplugin_countryName or "Unknown") .. "\n"
    DisplayText = DisplayText .. "Country Code:  " .. (locationTable.geoplugin_countryCode or "Unknown") .. "\n"
    DisplayText = DisplayText .. "Region:        " .. (locationTable.geoplugin_region or "Unknown") .. "\n"
    DisplayText = DisplayText .. "City:          " .. (locationTable.geoplugin_city or "Unknown") .. "\n"
    DisplayText = DisplayText .. "Latitude:      " .. (locationTable.geoplugin_latitude or "Unknown") .. "\n"
    DisplayText = DisplayText .. "Longitude:     " .. (locationTable.geoplugin_longitude or "Unknown") .. "\n"
    DisplayText = DisplayText .. "Timezone:      " .. (locationTable.geoplugin_timezone or "Unknown") .. "\n"
    DisplayText = DisplayText .. "Currency:      " .. (locationTable.geoplugin_currencyCode or "Unknown") .. "\n\n"
else
    DisplayText = DisplayText .. "(Raw JSON data below)\n" .. GeoPlug .. "\n\n"
end

DisplayText = DisplayText .. "=== HTTP CLIENT INFO ===\n"
-- Try to parse and format HTTPbin data
local success2, httpTable = pcall(function()
    return game:GetService("HttpService"):JSONDecode(HTTPbin)
end)
if success2 and httpTable then
    DisplayText = DisplayText .. "Origin IP:     " .. (httpTable.origin or "Unknown") .. "\n"
    DisplayText = DisplayText .. "User-Agent:    " .. (httpTable.headers and httpTable.headers["User-Agent"] or "Unknown") .. "\n"
    DisplayText = DisplayText .. "URL:           " .. (httpTable.url or "Unknown") .. "\n\n"
else
    DisplayText = DisplayText .. "(Raw JSON below)\n" .. HTTPbin .. "\n\n"
end

DisplayText = DisplayText .. string.rep("=", 40) .. "\n"
DisplayText = DisplayText .. "Data collected locally - NOT sent anywhere\n"
DisplayText = DisplayText .. "This information is only shown on your screen\n"
DisplayText = DisplayText .. string.rep("=", 40)

-- Apply text to label
infoLabel.Text = DisplayText
infoLabel.Size = UDim2.new(1, -10, 0, infoLabel.TextBounds.Y + 20)

-- Bottom button bar
local buttonBar = Instance.new("Frame")
buttonBar.Size = UDim2.new(1, 0, 0, 40)
buttonBar.Position = UDim2.new(0, 0, 1, -40)
buttonBar.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
buttonBar.BorderSize = 0
buttonBar.Parent = frame

-- Copy button
local copyButton = Instance.new("TextButton")
copyButton.Size = UDim2.new(0, 120, 0, 30)
copyButton.Position = UDim2.new(0.5, -125, 0.5, -15)
copyButton.Text = "Copy to Clipboard"
copyButton.TextScaled = true
copyButton.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
copyButton.BorderSize = 0
copyButton.Parent = buttonBar

-- Close button
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 80, 0, 30)
closeButton.Position = UDim2.new(0.5, 45, 0.5, -15)
closeButton.Text = "Close"
closeButton.TextScaled = true
closeButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeButton.BorderSize = 0
closeButton.Parent = buttonBar

-- Button functionality
local ClipboardService = game:GetService("ClipboardService")

copyButton.MouseButton1Click:Connect(function()
    ClipboardService:SetClipboard(DisplayText)
    copyButton.Text = "Copied!"
    copyButton.BackgroundColor3 = Color3.fromRGB(0, 180, 80)
    task.wait(1.5)
    copyButton.Text = "Copy to Clipboard"
    copyButton.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
end)

closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Optional: Allow dragging the window
local dragging = false
local dragStartPos
local dragStartMousePos

frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStartPos = frame.Position
        dragStartMousePos = input.Position
    end
end)

frame.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStartMousePos
        frame.Position = UDim2.new(dragStartPos.X.Scale, dragStartPos.X.Offset + delta.X, dragStartPos.Y.Scale, dragStartPos.Y.Offset + delta.Y)
    end
end)
