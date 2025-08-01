local player = game.Players.LocalPlayer
local humanoid = player.Character:WaitForChild("Humanoid")

local screenGui = Instance.new("ScreenGui", game.CoreGui)
local frame = Instance.new("Frame", screenGui)
local toggleButton = Instance.new("TextButton", frame)
local speedUpButton = Instance.new("TextButton", frame)
local speedDownButton = Instance.new("TextButton", frame)
local speedLabel = Instance.new("TextLabel", frame)

frame.Size = UDim2.new(0, 220, 0, 150)
frame.Position = UDim2.new(0, 100, 0, 100)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0

toggleButton.Size = UDim2.new(0, 200, 0, 30)
toggleButton.Position = UDim2.new(0, 10, 0, 10)
toggleButton.Text = "Speed: OFF"
toggleButton.BackgroundColor3 = Color3.fromRGB(100, 0, 0)

speedUpButton.Size = UDim2.new(0, 95, 0, 30)
speedUpButton.Position = UDim2.new(0, 10, 0, 50)
speedUpButton.Text = "Speed +"
speedUpButton.BackgroundColor3 = Color3.fromRGB(0, 100, 0)

speedDownButton.Size = UDim2.new(0, 95, 0, 30)
speedDownButton.Position = UDim2.new(0, 115, 0, 50)
speedDownButton.Text = "Speed -"
speedDownButton.BackgroundColor3 = Color3.fromRGB(0, 0, 100)

speedLabel.Size = UDim2.new(0, 200, 0, 30)
speedLabel.Position = UDim2.new(0, 10, 0, 90)
speedLabel.Text = "Current Speed: 16"
speedLabel.BackgroundColor3 = Color3.fromRGB(50, 50, 50)

local speedEnabled = false
local currentSpeed = 16

local function updateSpeed()
    if speedEnabled then
        humanoid.WalkSpeed = currentSpeed
    else
        humanoid.WalkSpeed = 16
    end
    speedLabel.Text = "Current Speed: "..humanoid.WalkSpeed
end

toggleButton.MouseButton1Click:Connect(function()
    speedEnabled = not speedEnabled
    toggleButton.Text = "Speed: "..(speedEnabled and "ON" or "OFF")
    toggleButton.BackgroundColor3 = speedEnabled and Color3.fromRGB(0,150,0) or Color3.fromRGB(100,0,0)
    updateSpeed()
end)

speedUpButton.MouseButton1Click:Connect(function()
    currentSpeed = currentSpeed + 10
    updateSpeed()
end)

speedDownButton.MouseButton1Click:Connect(function()
    currentSpeed = math.max(16, currentSpeed - 10)
    updateSpeed()
end)

-- Initial Update
updateSpeed()
