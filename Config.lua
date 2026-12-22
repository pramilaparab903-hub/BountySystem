local Config = {}

Config.Version = "1.0.0"
Config.Mode = "Aggressive"

Config.Targeting = {
    Method = "NearestPlayer",
    ScanInterval = 0.25,
    MaxRange = 100
}

Config.Combat = {
    FruitEnabled = true,
    MeleeEnabled = true,
    AutoAttack = false
}

return Config
