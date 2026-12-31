-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27863269, "Rocket Pilder", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Rocket Pilder",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "While the equipped monster is attacking, it cannot be destroyed by battle. At the end of the Damage Step, if the equipped monster attacked: The attack target loses ATK equal to the ATK of the equipped monster, until the End Phase.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
end)
