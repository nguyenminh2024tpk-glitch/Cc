local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local allowedKeys = {["1234"]=2, ["2222"]=2, ["2025"]=2}

local rainbowFrames, hue = {}, 0
RunService.Heartbeat:Connect(function()
    hue = (hue + 0.005) % 1
    for _, border in pairs(rainbowFrames) do
        if border and border.Parent then
            border.Color = Color3.fromHSV(hue, 0.8, 1)
        end
    end
end)
local function RainbowBorder(frame)
    local border = Instance.new("UIStroke", frame)
    border.Thickness = 3
    table.insert(rainbowFrames, border)
end

local function runMarquee()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    screenGui.IgnoreGuiInset = true
    local marquee = Instance.new("TextLabel", screenGui)
    marquee.Size = UDim2.new(0, 300, 0, 50)
    marquee.Position = UDim2.new(0, -300, 0.05, 0)
    marquee.BackgroundTransparency = 1
    marquee.Text = "Script by MinhMiner"
    marquee.TextColor3 = Color3.fromRGB(0, 0, 200)
    marquee.Font = Enum.Font.GothamBold
    marquee.TextScaled = true
    marquee.TextStrokeTransparency = 0
    local xPos = -marquee.AbsoluteSize.X
    local moveConnection
    moveConnection = RunService.RenderStepped:Connect(function()
        if marquee.Parent then
            xPos = xPos + 2
            if xPos > workspace.CurrentCamera.ViewportSize.X then
                xPos = -marquee.AbsoluteSize.X
            end
            marquee.Position = UDim2.new(0, xPos, 0.05, 0)
        else
            moveConnection:Disconnect()
        end
    end)
    local fadeIn = TweenService:Create(marquee, TweenInfo.new(1.5), {TextTransparency=0})
    local fadeOut = TweenService:Create(marquee, TweenInfo.new(1.5), {TextTransparency=1})
    spawn(function()
        while marquee.Parent do
            fadeIn:Play()
            fadeIn.Completed:Wait()
            wait(2)
            fadeOut:Play()
            fadeOut.Completed:Wait()
        end
    end)
end

local function loadTab1()
    if LocalPlayer.PlayerGui:FindFirstChild("Tab1Gui") then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "Tab1Gui"
    gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    local frame = Instance.new("Frame", gui)
    frame.Size = UDim2.new(0, 160, 0, 40)
    frame.Position = UDim2.new(0.6, 0, 0.4, 0)
    frame.BackgroundTransparency = 1
    local floatBtn = Instance.new("TextButton", frame)
    floatBtn.Size = UDim2.new(1, 0, 1, 0)
    floatBtn.Position = UDim2.new(0, 0, 0, 0)
    floatBtn.Text = "Float: Off"
    floatBtn.TextScaled = true
    floatBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    floatBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", floatBtn).CornerRadius = UDim.new(0, 10)
    local floatEnabled, floatPart, updateConnection = false
    local function stopFloat()
        if floatPart then floatPart:Destroy() floatPart = nil end
        if updateConnection then updateConnection:Disconnect() updateConnection = nil end
    end
    local function startFloat()
        stopFloat()
        local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
        if humanoidRootPart then
            floatPart = Instance.new("Part")
            floatPart.Size = Vector3.new(65, 1, 65)
            floatPart.Anchored = true
            floatPart.CanCollide = false
            floatPart.Transparency = 1
            floatPart.Parent = workspace
            updateConnection = RunService.Heartbeat:Connect(function()
                if floatPart and humanoidRootPart.Parent then
                    floatPart.Position = humanoidRootPart.Position - Vector3.new(0, 3, 0)
                end
            end)
        end
    end
    floatBtn.MouseButton1Click:Connect(function()
        floatEnabled = not floatEnabled
        if floatEnabled then startFloat() else stopFloat() end
        floatBtn.BackgroundColor3 = floatEnabled and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0)
        floatBtn.Text = floatEnabled and "Float: On" or "Float: Off"
    end)
    LocalPlayer.CharacterAdded:Connect(function(character)
        character:WaitForChild("HumanoidRootPart")
        if floatEnabled then startFloat() end
    end)
    local dragging, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
        end
    end)
    frame.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    RunService.RenderStepped:Connect(function()
        if dragging then
            local delta = LocalPlayer:GetMouse().Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

local function loadMainGui()
    if LocalPlayer.PlayerGui:FindFirstChild("MainGui") then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "MainGui"
    gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    local main = Instance.new("Frame", gui)
    main.Size = UDim2.new(0,320,0,220)
    main.Position = UDim2.new(0.5,-160,0.5,-110)
    main.BackgroundColor3 = Color3.fromRGB(30,30,40)
    Instance.new("UICorner", main).CornerRadius = UDim.new(0,12)
    RainbowBorder(main)
    local title = Instance.new("TextLabel", main)
    title.Size = UDim2.new(1,0,0,30)
    title.Text = "Main GUI - MinhMiner Script"
    title.TextColor3 = Color3.fromRGB(255,255,255)
    title.BackgroundTransparency = 1
    title.TextScaled = true
    local close = Instance.new("TextButton", main)
    close.Size = UDim2.new(0,25,0,25)
    close.Position = UDim2.new(1,-30,0,5)
    close.Text = "X"
    close.TextColor3 = Color3.fromRGB(255,255,255)
    close.BackgroundColor3 = Color3.fromRGB(200,50,50)
    close.MouseButton1Click:Connect(function() gui:Destroy() end)
    Instance.new("UICorner", close).CornerRadius = UDim.new(0,6)
    local minBtn = Instance.new("TextButton", main)
    minBtn.Size = UDim2.new(0,25,0,25)
    minBtn.Position = UDim2.new(1,-60,0,5)
    minBtn.Text = "-"
    minBtn.TextColor3 = Color3.fromRGB(255,255,255)
    minBtn.BackgroundColor3 = Color3.fromRGB(100,100,100)
    Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0,6)
    local minimized=false
    minBtn.MouseButton1Click:Connect(function()
        minimized=not minimized
        main.Size = minimized and UDim2.new(0,320,0,35) or UDim2.new(0,320,0,220)
    end)
    local tab1 = Instance.new("TextButton", main)
    tab1.Size = UDim2.new(0,80,0,35)
    tab1.Position = UDim2.new(0,10,0,50)
    tab1.Text = "Tab1"
    tab1.BackgroundColor3 = Color3.fromRGB(70,70,100)
    tab1.TextColor3 = Color3.fromRGB(255,255,255)
    tab1.MouseButton1Click:Connect(loadTab1)
    Instance.new("UICorner", tab1).CornerRadius = UDim.new(0,6)
    local tab2 = Instance.new("TextButton", main)
    tab2.Size = UDim2.new(0,80,0,35)
    tab2.Position = UDim2.new(0,110,0,50)
    tab2.Text = "Tab2"
    tab2.BackgroundColor3 = Color3.fromRGB(70,70,100)
    tab2.TextColor3 = Color3.fromRGB(255,255,255)
    tab2.MouseButton1Click:Connect(function() print("Tab2 chưa có chức năng") end)
    Instance.new("UICorner", tab2).CornerRadius = UDim.new(0,6)
    local tab3 = Instance.new("TextButton", main)
    tab3.Size = UDim2.new(0,80,0,35)
    tab3.Position = UDim2.new(0,210,0,50)
    tab3.Text = "Tab3"
    tab3.BackgroundColor3 = Color3.fromRGB(70,70,100)
    tab3.TextColor3 = Color3.fromRGB(255,255,255)
    tab3.MouseButton1Click:Connect(function() print("Tab3 chưa có chức năng") end)
    Instance.new("UICorner", tab3).CornerRadius = UDim.new(0,6)
end

local function showKeyBox()
    if LocalPlayer.PlayerGui:FindFirstChild("KeyGui") then return end
    local keyGui = Instance.new("ScreenGui")
    keyGui.Name = "KeyGui"
    keyGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    local bgFrame = Instance.new("Frame", keyGui)
    bgFrame.Size = UDim2.new(0,320,0,80)
    bgFrame.Position = UDim2.new(0.5,-160,0.5,-40)
    bgFrame.BackgroundColor3 = Color3.fromRGB(50,50,50)
    Instance.new("UICorner", bgFrame).CornerRadius = UDim.new(0,12)
    local keyBox = Instance.new("TextBox", bgFrame)
    keyBox.Size = UDim2.new(0,300,0,40)
    keyBox.Position = UDim2.new(0.5,-150,0.5,-20)
    keyBox.PlaceholderText = "Enter your key"
    keyBox.TextScaled = true
    keyBox.TextColor3 = Color3.fromRGB(0,0,0)
    keyBox.BackgroundColor3 = Color3.fromRGB(200,200,200)
    Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0,12)
    local keyButton = Instance.new("TextButton", bgFrame)
    keyButton.Size = UDim2.new(0,150,0,30)
    keyButton.Position = UDim2.new(0.5,-75,1,-35)
    keyButton.Text = "Submit"
    keyButton.TextColor3 = Color3.fromRGB(255,255,255)
    keyButton.BackgroundColor3 = Color3.fromRGB(0,200,0)
    keyButton.TextScaled = true
    Instance.new("UICorner", keyButton).CornerRadius = UDim.new(0,12)
    keyButton.MouseButton1Click:Connect(function()
        local key = keyBox.Text
        if allowedKeys[key] and allowedKeys[key] > 0 then
            allowedKeys[key] = allowedKeys[key]-1
            keyGui:Destroy()
            loadMainGui()
            runMarquee()
        else
            keyBox.Text = ""
            keyBox.PlaceholderText = "Invalid or expired key"
            keyBox.TextColor3 = Color3.fromRGB(200,0,0)
        end
    end)
end

showKeyBox()