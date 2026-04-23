local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local TitleBar = Instance.new("Frame")
local MinBtn = Instance.new("TextButton")
local Content = Instance.new("ScrollingFrame")
local CategoryFrame = Instance.new("ScrollingFrame")
local QuoteLabel = Instance.new("TextLabel")

-- Core Setup
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.DisplayOrder = 999

MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(200, 0, 0)
MainFrame.Position = UDim2.new(0.5, -160, 0.3, 0)
MainFrame.Size = UDim2.new(0, 320, 0, 380)
MainFrame.Active = true
MainFrame.Draggable = true

TitleBar.Size = UDim2.new(1, 0, 0, 35)
TitleBar.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
TitleBar.Parent = MainFrame

local Title = Instance.new("TextLabel", TitleBar)
Title.Size = UDim2.new(1, -40, 1, 0)
Title.Text = " KAIRYUU REPORTER [V2]"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.BackgroundTransparency = 1
Title.TextXAlignment = 0

MinBtn.Parent = TitleBar
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(1, -35, 0, 2)
MinBtn.Text = "-"
MinBtn.BackgroundColor3 = Color3.fromRGB(50, 0, 0)
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Sidebar for Categories
CategoryFrame.Parent = MainFrame
CategoryFrame.Size = UDim2.new(0, 80, 1, -85)
CategoryFrame.Position = UDim2.new(0, 5, 0, 40)
CategoryFrame.BackgroundTransparency = 1
CategoryFrame.CanvasSize = UDim2.new(0, 0, 2, 0)
CategoryFrame.ScrollBarThickness = 2

-- Main Content Area
Content.Parent = MainFrame
Content.Size = UDim2.new(1, -95, 1, -85)
Content.Position = UDim2.new(0, 90, 0, 40)
Content.BackgroundTransparency = 1
Content.CanvasSize = UDim2.new(0, 0, 2.5, 0)
Content.ScrollBarThickness = 4

QuoteLabel.Parent = MainFrame
QuoteLabel.Size = UDim2.new(1, 0, 0, 40)
QuoteLabel.Position = UDim2.new(0, 0, 1, -45)
QuoteLabel.Text = '"Stay in line, or the system will put you in your place."'
QuoteLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
QuoteLabel.Font = 3
QuoteLabel.TextSize = 12
QuoteLabel.TextWrapped = true

local L = Instance.new("UIListLayout", Content)
local L2 = Instance.new("UIListLayout", CategoryFrame)

-- Data
local reasons = {
    ["BULLY"] = "The user is targeting specific players with relentless harassment and personal attacks intended to cause emotional distress and toxicity.",
    ["SWEAR"] = "This player is bypassing filters to flood the chat with extreme profanity and vulgar slurs, creating a hostile environment for everyone.",
    ["CHEAT"] = "Player is utilizing third-party exploits to gain unfair advantages like speed and flight, destroying the competitive balance of the game.",
    ["SCAM"] = "User is attempting to steal items and account data through fraudulent trade promises and fake giveaway links to deceive others.",
    ["NSFW"] = "The user is sharing or describing adult-oriented content and imagery that is strictly forbidden and dangerous for the community.",
    ["TROLL"] = "Individual is intentionally disrupting the game flow for everyone else by sabotaging goals purely to provoke negative reactions.",
    ["LINKS"] = "Spamming malicious off-platform links that lead to phishing sites, posing a severe security threat to player account safety.",
    ["NAME"] = "The user has bypassed the name filter to display an offensive username containing slurs and vulgar references.",
    ["SEX"] = "Engaging in inappropriate romantic solicitations and sexually suggestive roleplay, violating safety policies regarding adult content."
}

-- Load Reason Function
function loadCategory(catName)
    for _, v in pairs(Content:GetChildren()) do if v:IsA("TextButton") then v:Destroy() end end
    local baseText = reasons[catName]
    
    for i = 1, 10 do
        local b = Instance.new("TextButton", Content)
        b.Size = UDim2.new(0.95, 0, 0, 50)
        b.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        b.Text = "Variation "..i..": "..baseText:sub(1, 40).."..."
        b.TextColor3 = Color3.fromRGB(255, 255, 255)
        b.TextSize = 10
        b.TextWrapped = true
        
        b.MouseButton1Click:Connect(function()
            setclipboard(baseText .. " (Ref ID: "..math.random(100,999)..")")
            b.Text = "COPIED!"
            task.wait(1)
            b.Text = "Variation "..i..": "..baseText:sub(1, 40).."..."
        end)
    end
end

-- Create Category Buttons
for name, _ in pairs(reasons) do
    local c = Instance.new("TextButton", CategoryFrame)
    c.Size = UDim2.new(1, 0, 0, 30)
    c.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
    c.Text = name
    c.TextColor3 = Color3.fromRGB(255, 255, 255)
    c.Font = 3
    c.MouseButton1Click:Connect(function() loadCategory(name) end)
end

-- Minimize
local m = false
MinBtn.MouseButton1Click:Connect(function()
    m = not m
    MainFrame:TweenSize(m and UDim2.new(0,320,0,35) or UDim2.new(0,320,0,380), "Out", "Quad", 0.3, true)
    Content.Visible = not m
    CategoryFrame.Visible = not m
    QuoteLabel.Visible = not m
    MinBtn.Text = m and "+" or "-"
end)

loadCategory("BULLY")
