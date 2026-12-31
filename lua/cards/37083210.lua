-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37083210, "Cross Counter", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If the DEF of an attacked Defense Position monster is higher than the ATK of your opponent's attacking monster, the Battle Damage inflicted to your opponent is doubled. Destroy the attacking monster after damage calculation.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
