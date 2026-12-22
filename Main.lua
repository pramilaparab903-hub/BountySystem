local Config = require(script.Parent.Config)

print("BountySystem Loaded!")
print("Version:", Config.Version)
print("Mode:", Config.Mode)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function GetNearestPlayer()
    local Character = LocalPlayer.Character
    if not Character then return nil end

    local Root = Character:FindFirstChild("HumanoidRootPart")
    if not Root then return nil end

    local Nearest = nil
    local ShortestDistance = Config.Targeting.MaxRange

    for _, Player in ipairs(Players:GetPlayers()) do
        if Player ~= LocalPlayer and Player.Character then
            local TargetRoot =
                Player.Character:FindFirstChild("HumanoidRootPart")

            if TargetRoot then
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

print("Nearest-player targeting initialized!")
