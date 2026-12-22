local MeleeCombos = {}

MeleeCombos.Combos = {
    {
        Name = "Basic Melee Combo",
        Type = "Melee",
        Enabled = true
    },

    {
        Name = "Advanced Melee Combo",
        Type = "Melee",
        Enabled = true
    },

    {
        Name = "Final Strike",
        Type = "Melee",
        Enabled = false
    }
}

function MeleeCombos.GetCombos()
    return MeleeCombos.Combos
end

return MeleeCombos
