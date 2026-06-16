local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = game.Workspace.CurrentCamera
local player = game.Players.LocalPlayer
local mouse = player:GetMouse()

-- إنشاء القائمة
local ScreenGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
local Frame = Instance.new("Frame", ScreenGui)
local ToggleButton = Instance.new("TextButton", Frame)

Frame.Size = UDim2.new(0, 150, 0, 50); Frame.Position = UDim2.new(0.5, -75, 0.5, -25)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30); Frame.Draggable = true
ToggleButton.Size = UDim2.new(1, 0, 1, 0); ToggleButton.Text = "تفعيل الطيران"

local active = false
ToggleButton.MouseButton1Click:Connect(function()
    active = not active
    ToggleButton.Text = active and "تعطيل الطيران" or "تفعيل الطيران"
end)

-- حلقة الحركة المباشرة
RunService.RenderStepped:Connect(function()
    if active then
        local char = player.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        local handle = tool and tool:FindFirstChild("Handle")
        
        if handle then
            -- فك التجميد وتجاهل قيود اللعبة
            handle.Anchored = true
            
            -- حركة السلاح باتجاه الكاميرا (بدون مفاتيح معقدة للتأكد من التشغيل)
            local targetPos = Camera.CFrame.Position + (Camera.CFrame.LookVector * 10)
            handle.CFrame = CFrame.new(targetPos, targetPos + Camera.CFrame.LookVector)
            
            Camera.CameraSubject = handle
        end
    else
        -- إعادة الكاميرا للوضع الطبيعي
        if Camera.CameraSubject ~= player.Character:FindFirstChild("Humanoid") then
            Camera.CameraSubject = player.Character:FindFirstChild("Humanoid")
        end
    end
end)
