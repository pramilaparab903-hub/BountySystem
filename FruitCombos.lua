local FruitCombos = {}

FruitCombos.Combos = {
    {
        Name = "Basic Fruit Combo",
        Type = "Fruit",
        Enabled = true
    },

    {
        Name = "Advanced Fruit Combo",
        Type = "Fruit",
        Enabled = true
    },

    {
        Name = "Finisher",
        Type = "Fruit",
        Enabled = false
    }
}

function FruitCombos.GetCombos()
    return FruitCombos.Combos
end

return FruitCombos
