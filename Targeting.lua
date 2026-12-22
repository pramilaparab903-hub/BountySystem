local Players = game:GetService("Players")

local Targeting = {}

function Targeting.GetNearestPlayer()
    local LocalPlayer = Players.LocalPlayer
    local Character = LocalPlayer.Character

    if not Character then return nil end

    local Root = Character:FindFirstChild("HumanoidRootPart")
    if not Root then return nil end

    local Nearest = nil
    local ShortestDistance = math.huge

    for _, Player in ipairs(Players:GetPlayers()) do
        if Player ~= LocalPlayer and Player.Character then
            local TargetRoot =
                Player.Character:FindFirstChild("HumanoidRootPart")

            local Humanoid =
                Player.Character:FindFirstChildOfClass("Humanoid")

            if TargetRoot and Humanoid and Humanoid.Health > 0 then
                local Distance =
                    (Root.Position - TargetRoot.Position).Magnitude

                if Distance < ShortestDistance then
                    ShortestDistance = Distance
                    Nearest = Player
                end
            end
        end
    end

    return Nearest, ShortestDistance
end

return Targeting
