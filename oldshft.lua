-- LocalScript: помести в StarterPlayerScripts

local player = game.Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera

local humanoid
local renderConn
local lastAppliedOffset = nil

-- ===== НАСТРОЙКИ =====
local SHIFT_OFFSET = Vector3.new(1.2, 0.8, 0)
local FIRST_PERSON_DISTANCE = 1.5
-- ======================

local function getHead()
    if not humanoid or not humanoid.Parent then return nil end
    return humanoid.Parent:FindFirstChild("Head")
end

local function isFirstPerson()
    local head = getHead()
    if not head then return false end
    
    -- Считаем расстояние от камеры до головы БЕЗ учёта вертикали (только X и Z)
    local camPos = Camera.CFrame.Position
    local headPos = head.Position
    local horizontalDist = (Vector3.new(camPos.X, 0, camPos.Z) - Vector3.new(headPos.X, 0, headPos.Z)).Magnitude
    
    -- В первом лице камера почти совпадает с головой по горизонтали
    return horizontalDist < FIRST_PERSON_DISTANCE
end

local function applyOffset(offset)
    if humanoid and humanoid.Parent and lastAppliedOffset ~= offset then
        humanoid.CameraOffset = offset
        lastAppliedOffset = offset
    end
end

local function onCharacterAdded(character)
    humanoid = character:WaitForChild("Humanoid")
    humanoid.CameraOffset = Vector3.new(0, 0, 0)
    lastAppliedOffset = Vector3.new(0, 0, 0)

    if renderConn then
        renderConn:Disconnect()
        renderConn = nil
    end

    renderConn = RunService.RenderStepped:Connect(function()
        if not humanoid or not humanoid.Parent or not Camera then
            return
        end

        local isLocked = (UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter)
        local firstPerson = isFirstPerson()

        -- В первом лице — всегда без оффсета, независимо от Shift Lock
        if firstPerson then
            applyOffset(Vector3.new(0, 0, 0))
            return
        end

        -- В третьем лице — оффсет только при Shift Lock
        if isLocked then
            applyOffset(SHIFT_OFFSET)
        else
            applyOffset(Vector3.new(0, 0, 0))
        end
    end)
end

player.CharacterAdded:Connect(onCharacterAdded)

if player.Character then
    onCharacterAdded(player.Character)
end

player.CharacterRemoving:Connect(function()
    humanoid = nil
    lastAppliedOffset = nil
    if renderConn then
        renderConn:Disconnect()
        renderConn = nil
    end
end)
