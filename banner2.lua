local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local fenv = getfenv()
local IMAGE_URL = "https://raw.githubusercontent.com/fairyspins/Preppy-photos/refs/heads/main/IMG_20261006_213906_612.jpg"
local FILE_NAME = "kendi_banner.jpg"
local AVATAR_URL = ""
local LocalPlayer = Players.LocalPlayer
local playerNick = LocalPlayer.Name
writefile(FILE_NAME, game:HttpGet(IMAGE_URL))
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KendiBanner"
screenGui.DisplayOrder = 999
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local container = Instance.new("Frame")
container.Name = "Container"
container.Size = UDim2.new(0, 290, 0, 105)
container.Position = UDim2.new(0.5, 0, 0, 10)
container.AnchorPoint = Vector2.new(0.5, 0)
container.BackgroundTransparency = 1
container.Active = true
container.Parent = screenGui
local imageLabel = Instance.new("ImageLabel")
imageLabel.Name = "Banner"
imageLabel.Size = UDim2.new(0, 210, 0, 100)
imageLabel.Position = UDim2.new(0, 0, 0, 0)
imageLabel.BackgroundTransparency = 1
imageLabel.Image = fenv.getcustomasset(FILE_NAME)
imageLabel.ScaleType = Enum.ScaleType.Stretch
imageLabel.Parent = container
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 14)
UICorner.Parent = imageLabel
local titleText = Instance.new("TextLabel")
titleText.Name = "TitleText"
titleText.Size = UDim2.new(1, -10, 0, 38)
titleText.Position = UDim2.new(0, 5, 0, 2)
titleText.BackgroundTransparency = 1
titleText.Text = "User (Ornament+ only):"
titleText.TextColor3 = Color3.fromRGB(255, 255, 255)
titleText.Font = Enum.Font.GothamBold
titleText.TextScaled = false
titleText.TextSize = 20
titleText.TextWrapped = false
titleText.TextStrokeTransparency = 1
titleText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
local titleStroke = Instance.new("UIStroke")
titleStroke.Thickness = 1.1
titleStroke.Color = Color3.fromRGB(0, 0, 0)
titleStroke.Transparency = 0
titleStroke.Parent = titleText
titleText.ZIndex = 2
titleText.Parent = imageLabel
local nickText = Instance.new("TextLabel")
nickText.Name = "NickText"
nickText.Size = UDim2.new(1, -20, 0, 35)
nickText.Position = UDim2.new(0, 10, 0, 60)
nickText.BackgroundTransparency = 1
nickText.Text = playerNick
nickText.TextColor3 = Color3.fromRGB(255, 255, 255)
nickText.Font = Enum.Font.GothamBold
nickText.TextScaled = false
nickText.TextSize = 28
nickText.TextWrapped = false
nickText.TextStrokeTransparency = 1
nickText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
local nickStroke = Instance.new("UIStroke")
nickStroke.Thickness = 1.1
nickStroke.Color = Color3.fromRGB(0, 0, 0)
nickStroke.Transparency = 0
nickStroke.Parent = nickText
nickText.ZIndex = 2
nickText.Parent = imageLabel
local avatarFrame = Instance.new("Frame")
avatarFrame.Name = "AvatarFrame"
avatarFrame.Size = UDim2.new(0, 55, 0, 90)
avatarFrame.Position = UDim2.new(0, 215, 0, 5)
avatarFrame.BackgroundTransparency = 1
avatarFrame.BorderSizePixel = 0
avatarFrame.ZIndex = 2
avatarFrame.Parent = container
local avatarImage = Instance.new("ImageLabel")
avatarImage.Name = "AvatarImage"
avatarImage.Size = UDim2.new(1, 0, 1, 0)
avatarImage.BackgroundTransparency = 1
avatarImage.ScaleType = Enum.ScaleType.Fit
avatarImage.ZIndex = 3
avatarImage.Parent = avatarFrame
if AVATAR_URL ~= "" then
    avatarImage.Image = AVATAR_URL
else
    avatarImage.Image =
        "rbxthumb://type=Avatar&id="
        .. LocalPlayer.UserId
        .. "&w=420&h=420"
end
local lockButton = Instance.new("TextButton")
lockButton.Name = "LockButton"
lockButton.Size = UDim2.new(0, 18, 0, 18)
lockButton.Position = UDim2.new(0, 185, 0, 3)
lockButton.BackgroundTransparency = 1
lockButton.Text = ""
lockButton.TextColor3 = Color3.fromRGB(255, 200, 50)
lockButton.TextScaled = true
lockButton.Font = Enum.Font.GothamBlack
lockButton.ZIndex = 4
lockButton.Parent = container
local isLocked = false
lockButton.MouseButton1Click:Connect(function()
    isLocked = not isLocked
    if isLocked then
        lockButton.Text = ""
        lockButton.TextColor3 = Color3.fromRGB(255, 80, 80)
    else
        lockButton.Text = ""
        lockButton.TextColor3 = Color3.fromRGB(255, 200, 50)
    end
end)
local dragging = false
local dragStart = nil
local startPos = nil
local touchedLock = false
lockButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        touchedLock = true
    end
end)
lockButton.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        touchedLock = false
    end
end)
container.InputBegan:Connect(function(input)
    if isLocked then
        return
    end
    if touchedLock then
        return
    end
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = container.Position
    end
end)
container.InputChanged:Connect(function(input)
    if dragging and not isLocked then
        if input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            container.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end
end)
container.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)
