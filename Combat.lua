local Combat = {}

Combat.Settings = {
    FruitEnabled = true,
    MeleeEnabled = true,
    AttackRange = 12,
    Cooldown = 0.8
}

function Combat.GetAvailableStyles()
    local styles = {}

    if Combat.Settings.FruitEnabled then
        table.insert(styles, "Fruit")
    end

    if Combat.Settings.MeleeEnabled then
        table.insert(styles, "Melee")
    end

    return styles
end

function Combat.GetStatus()
    return {
        Mode = "Aggressive",
        Weapons = Combat.GetAvailableStyles(),
        AutoAttack = false
    }
end

return Combat
