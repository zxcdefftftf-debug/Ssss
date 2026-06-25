-- ZEBIN HUB | FULL FEATURES (Key: SERIY-290 | WallBang, InfAmmo, GodMode)
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- GUI Setup
local ScreenGui = Instance.new("ScreenGui", CoreGui)
local MainFrame = Instance.new("Frame", ScreenGui); MainFrame.Size = UDim2.new(0, 200, 0, 350); MainFrame.Position = UDim2.new(0.5, -100, 0.5, -175); MainFrame.BackgroundColor3 = Color3.fromRGB(30,30,30); MainFrame.Visible = true; MainFrame.Active = true; MainFrame.Draggable = true 

-- Toggles
local Toggles = {ESP = false, Aimbot = false, GodMode = false, InfAmmo = false, WallBang = false}
local function CreateToggle(name, y)
    local btn = Instance.new("TextButton", MainFrame); btn.Size = UDim2.new(0, 180, 0, 40); btn.Position = UDim2.new(0, 10, 0, y)
    btn.Text = name; btn.MouseButton1Click:Connect(function() Toggles[name] = not Toggles[name]; btn.BackgroundColor3 = Toggles[name] and Color3.fromRGB(0,255,0) or Color3.fromRGB(45,45,45) end)
end

CreateToggle("ESP", 10); CreateToggle("Aimbot", 60); CreateToggle("GodMode", 110); CreateToggle("InfAmmo", 160); CreateToggle("WallBang", 210)

RunService.RenderStepped:Connect(function()
    -- GodMode
    if Toggles.GodMode and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(0, 50, 0)
    end
    
    -- Infinite Ammo (Forces all tools/weapons to 999)
    if Toggles.InfAmmo then
        for _, tool in pairs(LocalPlayer.Character:GetChildren()) do
            if tool:IsA("Tool") and tool:FindFirstChild("Ammo") then
                tool.Ammo.Value = 999
            end
        end
    end

    -- WallBang (Ignore raycast collision)
    if Toggles.WallBang then
        for _, p in pairs(workspace:GetDescendants()) do
            if p:IsA("BasePart") and p.Transparency < 1 then
                p.CanCollide = false
            end
        end
    end

    -- ESP & Aimbot
    if Toggles.ESP then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and not p.Character:FindFirstChild("ESPHighlight") then
                local hl = Instance.new("Highlight", p.Character); hl.Name = "ESPHighlight"; hl.FillColor = Color3.fromRGB(255,0,0)
            end
        end
    end
    
    if Toggles.Aimbot and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local closest, min = nil, 500
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                local pos, vis = Camera:WorldToViewportPoint(p.Character.Head.Position)
                local dist = (Vector2.new(pos.X, pos.Y) - Camera.ViewportSize/2).Magnitude
                if vis and dist < min then closest = p.Character.Head; min = dist end
            end
        end
        if closest then Camera.CFrame = CFrame.new(Camera.CFrame.Position, closest.Position) end
    end
end)
