local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- ANA EKRAN
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AquaMatrix_Final_Edition"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- SÜRÜKLEME SİSTEMİ (PC & MOBİL %100 UYUMLU)
local function makeDraggable(frame)
    local dragging, dragInput, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- TOGGLE CONTAINER (TAM SOL ALT KÖŞE)
local ToggleContainer = Instance.new("Frame", ScreenGui)
ToggleContainer.Size = UDim2.new(0, 100, 0, 100)
-- SOL ALT KÖŞEYE SABİTLEDİM:
ToggleContainer.Position = UDim2.new(0, 15, 1, -115) 
ToggleContainer.BackgroundTransparency = 1
ToggleContainer.Active = true

local SpikeHolder = Instance.new("Frame", ToggleContainer)
SpikeHolder.Size = UDim2.new(1, 0, 1, 0); SpikeHolder.BackgroundTransparency = 1; SpikeHolder.AnchorPoint = Vector2.new(0.5, 0.5); SpikeHolder.Position = UDim2.new(0.5, 0, 0.5, 0)

for i = 1, 12 do
    local spike = Instance.new("Frame", SpikeHolder)
    spike.Size = UDim2.new(0, 5, 0, 50); spike.AnchorPoint = Vector2.new(0.5, 1); spike.Position = UDim2.new(0.5, 0, 0.5, 0); spike.BackgroundColor3 = Color3.fromRGB(0, 150, 255); spike.BorderSizePixel = 0; spike.Rotation = (i - 1) * (360 / 12)
    local grad = Instance.new("UIGradient", spike)
    grad.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)}); grad.Rotation = 90
end
RunService.RenderStepped:Connect(function() SpikeHolder.Rotation = SpikeHolder.Rotation + 3 end)

local ToggleButton = Instance.new("ImageButton", ToggleContainer)
ToggleButton.Size = UDim2.new(0, 65, 0, 65); ToggleButton.Position = UDim2.new(0.5, -32, 0.5, -32); ToggleButton.BackgroundColor3 = Color3.fromRGB(5, 15, 25); ToggleButton.ZIndex = 5; Instance.new("UICorner", ToggleButton).CornerRadius = UDim.new(1, 0)
local Image1 = Instance.new("ImageLabel", ToggleButton); Image1.Size = UDim2.new(1,0,1,0); Image1.BackgroundTransparency = 1; Image1.Image = "rbxassetid://6486201086"; Image1.ZIndex = 6; Instance.new("UICorner", Image1).CornerRadius = UDim.new(1,0)

-- ANA PANEL
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 550, 0, 450); MainFrame.Position = UDim2.new(0.5, -275, 0.5, -225); MainFrame.BackgroundColor3 = Color3.fromRGB(5, 15, 25); MainFrame.BackgroundTransparency = 0.2; MainFrame.Active = true; MainFrame.Visible = false
Instance.new("UIStroke", MainFrame).Color = Color3.fromRGB(0, 120, 200)

local Title = Instance.new("TextLabel", MainFrame)
Title.Text = "super duper cool GUI for cool ppl"
Title.Size = UDim2.new(1, 0, 0, 40); Title.TextColor3 = Color3.new(1, 1, 1); Title.Font = 17; Title.TextSize = 15; Title.TextXAlignment = 0; Title.BackgroundTransparency = 1

local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Size = UDim2.new(0, 130, 1, -50); Sidebar.Position = UDim2.new(0, 10, 0, 45); Sidebar.BackgroundTransparency = 1
Instance.new("UIListLayout", Sidebar).Padding = UDim.new(0, 5)

local ContentArea = Instance.new("ScrollingFrame", MainFrame)
ContentArea.Size = UDim2.new(1, -160, 1, -60); ContentArea.Position = UDim2.new(0, 145, 0, 50); ContentArea.BackgroundTransparency = 1; ContentArea.BorderSizePixel = 0; ContentArea.ScrollBarThickness = 3
local ContentList = Instance.new("UIListLayout", ContentArea); ContentList.Padding = UDim.new(0, 8)

ContentList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    ContentArea.CanvasSize = UDim2.new(0, 0, 0, ContentList.AbsoluteContentSize.Y + 10)
end)

makeDraggable(ToggleContainer); makeDraggable(MainFrame)
ToggleButton.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

local function clearArea()
    for _, v in pairs(ContentArea:GetChildren()) do if not v:IsA("UIListLayout") then v:Destroy() end end
end

local function createTab(name, callback)
    local btn = Instance.new("TextButton", Sidebar)
    btn.Size = UDim2.new(1, 0, 0, 40); btn.BackgroundColor3 = Color3.fromRGB(0, 65, 95); btn.Text = name; btn.TextColor3 = Color3.new(1,1,1); btn.Font = 17; btn.TextSize = 16; Instance.new("UICorner", btn)
    btn.MouseButton1Click:Connect(callback)
end

local function createBtn(text, callback)
    local b = Instance.new("TextButton", ContentArea)
    b.Size = UDim2.new(1, -10, 0, 45); b.BackgroundColor3 = Color3.fromRGB(0, 40, 70); b.Text = text; b.TextColor3 = Color3.new(1,1,1); b.Font = 17; b.TextSize = 16; Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(callback)
end

-- SEKMELER
createTab("Info", function()
    clearArea()
    for _, p in pairs(Players:GetPlayers()) do
        local card = Instance.new("Frame", ContentArea)
        card.Size = UDim2.new(1, -10, 0, 70); card.BackgroundColor3 = Color3.fromRGB(15, 25, 45); card.BackgroundTransparency = 0.5; Instance.new("UICorner", card)
        
        local pp = Instance.new("ImageLabel", card)
        pp.Size = UDim2.new(0, 50, 0, 50); pp.Position = UDim2.new(0, 10, 0.5, -25); pp.BackgroundTransparency = 1
        pp.Image = Players:GetUserThumbnailAsync(p.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
        Instance.new("UICorner", pp).CornerRadius = UDim.new(1, 0)
        
        local nameTxt = Instance.new("TextLabel", card)
        nameTxt.Text = p.DisplayName .. " (@" .. p.Name .. ")"; nameTxt.Size = UDim2.new(1, -70, 0.5, 0); nameTxt.Position = UDim2.new(0, 70, 0.1, 0); nameTxt.TextColor3 = Color3.new(1, 1, 1); nameTxt.BackgroundTransparency = 1; nameTxt.TextXAlignment = 0; nameTxt.Font = 17; nameTxt.TextSize = 14
        
        local ageTxt = Instance.new("TextLabel", card)
        ageTxt.Text = "Account Age: " .. p.AccountAge .. " days"; ageTxt.Size = UDim2.new(1, -70, 0.4, 0); ageTxt.Position = UDim2.new(0, 70, 0.5, 0); ageTxt.TextColor3 = Color3.fromRGB(0, 180, 255); ageTxt.BackgroundTransparency = 1; ageTxt.TextXAlignment = 0; ageTxt.Font = 17; ageTxt.TextSize = 12
    end
end)

createTab("Scripts", function() 
    clearArea() 
    createBtn("Caducus FE (R6)", function() loadstring(game:HttpGet('https://raw.githubusercontent.com/imlagging678-lab/caducus/refs/heads/main/v2'))() end)
end)

createTab("Externals", function() 
    clearArea() 
    createBtn("FE Bypass (Filter Disabler)", function() loadstring(game:HttpGet('https://raw.githubusercontent.com/imlagging678-lab/fe/refs/heads/main/c'))() end)
    createBtn("Infinite Yield", function() loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))() end)
    createBtn("FE Collection (Works)", function() loadstring(game:HttpGet('https://raw.githubusercontent.com/imlagging678-lab/fecollection/refs/heads/main/works'))() end)
end)
