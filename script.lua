print("99Nights VoidWar Loaded")

local plr = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- Settings
local settings = {
    bringEnabled = false,
    autoTagEnabled = true,
    bringDistance = 50,
    autoCollect = false
}

-- GUI
local gui = Instance.new("ScreenGui")
gui.Parent = plr:WaitForChild("PlayerGui")
gui.Name = "VoidWar99Nights"

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 450, 0, 450)
main.Position = UDim2.new(0.5, -225, 0.5, -225)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
main.BackgroundTransparency = 0.15
main.BorderSizePixel = 0

-- Title
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
title.BackgroundTransparency = 0.2
title.Text = "99Nights VoidWar V2"
title.TextColor3 = Color3.fromRGB(255, 80, 120)
title.TextSize = 20
title.Font = Enum.Font.GothamBold

-- Stats display
local statsFrame = Instance.new("Frame", main)
statsFrame.Size = UDim2.new(1, -20, 0, 60)
statsFrame.Position = UDim2.new(0, 10, 0, 45)
statsFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
statsFrame.BackgroundTransparency = 0.5

local itemsCount = Instance.new("TextLabel", statsFrame)
itemsCount.Size = UDim2.new(1, 0, 0, 20)
itemsCount.Position = UDim2.new(0, 0, 0, 5)
itemsCount.BackgroundTransparency = 1
itemsCount.Text = "Resources: 0"
itemsCount.TextColor3 = Color3.new(1, 1, 1)
itemsCount.TextSize = 14

local bringDistText = Instance.new("TextLabel", statsFrame)
bringDistText.Size = UDim2.new(1, 0, 0, 20)
bringDistText.Position = UDim2.new(0, 0, 0, 30)
bringDistText.BackgroundTransparency = 1
bringDistText.Text = "Bring Range: 50"
bringDistText.TextColor3 = Color3.new(1, 1, 1)
bringDistText.TextSize = 14

-- Item list
local itemList = Instance.new("ScrollingFrame", main)
itemList.Size = UDim2.new(1, -20, 1, -170)
itemList.Position = UDim2.new(0, 10, 0, 115)
itemList.BackgroundTransparency = 1
itemList.CanvasSize = UDim2.new(0, 0, 0, 0)
itemList.ScrollBarThickness = 6

local itemLayout = Instance.new("UIListLayout", itemList)
itemLayout.SortOrder = Enum.SortOrder.Name
itemLayout.Padding = UDim.new(0, 2)

-- Control buttons
local buttonFrame = Instance.new("Frame", main)
buttonFrame.Size = UDim2.new(1, -20, 0, 100)
buttonFrame.Position = UDim2.new(0, 10, 1, -110)
buttonFrame.BackgroundTransparency = 1

local bringButton = Instance.new("TextButton", buttonFrame)
bringButton.Size = UDim2.new(1, 0, 0, 35)
bringButton.Position = UDim2.new(0, 0, 0, 0)
bringButton.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
bringButton.Text = "🔘 BRING ITEMS: OFF"
bringButton.TextColor3 = Color3.new(1, 1, 1)
bringButton.TextSize = 14

local tagButton = Instance.new("TextButton", buttonFrame)
tagButton.Size = UDim2.new(1, 0, 0, 35)
tagButton.Position = UDim2.new(0, 0, 0, 40)
tagButton.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
tagButton.Text = "🏷️ AUTO TAG: ON"
tagButton.TextColor3 = Color3.new(1, 1, 1)
tagButton.TextSize = 14

local rangeSlider = Instance.new("TextButton", buttonFrame)
rangeSlider.Size = UDim2.new(1, 0, 0, 35)
rangeSlider.Position = UDim2.new(0, 0, 0, 80)
rangeSlider.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
rangeSlider.Text = "📏 BRING RANGE: 50"
rangeSlider.TextColor3 = Color3.new(1, 1, 1)
rangeSlider.TextSize = 14

-- 99Nights specific resources
local function isResource(part)
    local name = string.lower(part.Name)
    local resources = {
        "coin", "gold", "silver", "gem", "crystal", "ore", "metal",
        "wood", "stone", "leather", "cloth", "herb", "potion", "food",
        "meat", "berry", "mushroom", "scrap", "part", "core", "essence",
        "soul", "dark", "light", "fire", "ice", "thunder", "wind"
    }
    
    for _, res in pairs(resources) do
        if name:find(res) then
            return true
        end
    end
    
    if part:IsA("Tool") or part:IsA("MeshPart") and part:FindFirstChild("Handle") then
        return true
    end
    
    return false
end

-- Auto tag function
local function autoTag()
    if not settings.autoTagEnabled then return end
    
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") or v:IsA("MeshPart") or v:IsA("Tool") then
            if isResource(v) then
                if not v:FindFirstChild("ResourceTag") then
                    local tag = Instance.new("BoolValue", v)
                    tag.Name = "ResourceTag"
                    tag.Value = true
                    
                    -- Visual highlight for 99Nights
                    local highlight = Instance.new("Highlight", v)
                    highlight.FillColor = Color3.fromRGB(255, 100, 150)
                    highlight.OutlineColor = Color3.fromRGB(255, 50, 100)
                    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    highlight.FillTransparency = 0.5
                end
            end
        end
    end
end

-- Bring items function
local function bringItems()
    if not settings.bringEnabled then return end
    
    local char = plr.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    
    local hrp = char.HumanoidRootPart
    local hrpPos = hrp.Position
    
    for _, v in pairs(workspace:GetDescendants()) do
        if (v:IsA("BasePart") or v:IsA("MeshPart")) and v:FindFirstChild("ResourceTag") then
            local distance = (v.Position - hrpPos).Magnitude
            
            if distance <= settings.bringDistance and distance > 2 then
                local direction = (hrpPos - v.Position).Unit
                local velocity = direction * math.min(60, 250 / distance)
                
                if v:IsA("BasePart") then
                    v.Velocity = velocity
                    v.CanCollide = false
                    
                    -- Reset collision after delay
                    game:GetService("Debris"):AddItem(Instance.new("BoolValue"), 2)
                    task.wait(2)
                    v.CanCollide = true
                end
                
                -- Visual effect
                if not v:FindFirstChild("BringEffect") then
                    local trail = Instance.new("Trail", v)
                    trail.Lifetime = 0.15
                    trail.Color = ColorSequence.new(Color3.fromRGB(255, 100, 150))
                    trail.Transparency = NumberSequence.new(0.5, 1)
                    trail.Name = "BringEffect"
                    game:GetService("Debris"):AddItem(trail, 0.5)
                end
            end
        end
    end
end

-- Auto collect (pick up items when close)
local function autoCollect()
    if not settings.autoCollect then return end
    
    local char = plr.Character
    if not char then return end
    
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and v:FindFirstChild("ResourceTag") then
            local distance = (v.Position - hrp.Position).Magnitude
            if distance <= 8 then
                firetouchinterest(hrp, v, 0)
                firetouchinterest(hrp, v, 1)
            end
        end
    end
end

-- Clear all tags
local function clearTags()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:FindFirstChild("ResourceTag") then
            v.ResourceTag:Destroy()
        end
        local highlight = v:FindFirstChildWhichIsA("Highlight")
        if highlight then highlight:Destroy() end
    end
end

-- Update UI
local function updateUI()
    for _, child in pairs(itemList:GetChildren()) do
        if child:IsA("TextLabel") then
            child:Destroy()
        end
    end
    
    local char = plr.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    
    local hrpPos = char.HumanoidRootPart.Position
    local items = {}
    local count = 0
    
    for _, v in pairs(workspace:GetDescendants()) do
        if (v:IsA("BasePart") or v:IsA("MeshPart")) and v:FindFirstChild("ResourceTag") then
            local dist = (v.Position - hrpPos).Magnitude
            table.insert(items, {obj = v, name = v.Name, dist = dist})
            count = count + 1
        end
    end
    
    itemsCount.Text = "Resources: " .. count
    
    table.sort(items, function(a, b) return a.dist < b.dist end)
    
    for i, item in pairs(items) do
        if i <= 50 then
            local itemLabel = Instance.new("TextLabel", itemList)
            itemLabel.Size = UDim2.new(1, 0, 0, 22)
            itemLabel.BackgroundTransparency = 1
            itemLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            itemLabel.TextXAlignment = Enum.TextXAlignment.Left
            itemLabel.Text = string.format("%s - %.0f", item.name, item.dist)
            itemLabel.TextSize = 12
            
            if item.dist <= settings.bringDistance then
                itemLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
            elseif item.dist <= 100 then
                itemLabel.TextColor3 = Color3.fromRGB(255, 255, 100)
            else
                itemLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
            end
        end
    end
    
    itemList.CanvasSize = UDim2.new(0, 0, 0, math.min(#items, 50) * 24 + 10)
end

-- Main loop
local lastUpdate = 0
local function updateLoop()
    local now = tick()
    
    if settings.autoTagEnabled then
        autoTag()
    end
    
    if settings.bringEnabled then
        bringItems()
    end
    
    if settings.autoCollect then
        autoCollect()
    end
    
    if now - lastUpdate >= 0.15 then
        updateUI()
        lastUpdate = now
    end
end

-- Button controls
bringButton.MouseButton1Click:Connect(function()
    settings.bringEnabled = not settings.bringEnabled
    bringButton.Text = settings.bringEnabled and "🔘 BRING ITEMS: ON" or "🔘 BRING ITEMS: OFF"
    bringButton.BackgroundColor3 = settings.bringEnabled and Color3.fromRGB(80, 50, 70) or Color3.fromRGB(40, 40, 55)
end)

tagButton.MouseButton1Click:Connect(function()
    settings.autoTagEnabled = not settings.autoTagEnabled
    tagButton.Text = settings.autoTagEnabled and "🏷️ AUTO TAG: ON" or "🏷️ AUTO TAG: OFF"
    tagButton.BackgroundColor3 = settings.autoTagEnabled and Color3.fromRGB(80, 50, 70) or Color3.fromRGB(40, 40, 55)
    
    if not settings.autoTagEnabled then
        clearTags()
    end
end)

-- Range slider
local rangeValues = {25, 50, 75, 100, 150, 200}
local rangeIndex = 2

rangeSlider.MouseButton1Click:Connect(function()
    rangeIndex = rangeIndex % #rangeValues + 1
    settings.bringDistance = rangeValues[rangeIndex]
    rangeSlider.Text = "📏 BRING RANGE: " .. settings.bringDistance
    bringDistText.Text = "Bring Range: " .. settings.bringDistance
end)

-- Draggable GUI
local dragging = false
local dragStart = nil
local startPos = nil

main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Hotkeys
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.B then
        bringButton.MouseButton1Click:Fire()
    elseif input.KeyCode == Enum.KeyCode.T then
        tagButton.MouseButton1Click:Fire()
    elseif input.KeyCode == Enum.KeyCode.R then
        rangeSlider.MouseButton1Click:Fire()
    elseif input.KeyCode == Enum.KeyCode.C then
        settings.autoCollect = not settings.autoCollect
    end
end)

-- Start
RunService.RenderStepped:Connect(updateLoop)

print("99Nights VoidWar V2 Loaded!")
print("Hotkeys: B - BRING | T - TAG | R - RANGE | C - AUTO COLLECT")
