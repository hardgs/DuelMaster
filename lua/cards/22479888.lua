-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22479888, "Clay Charge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When an \"Elemental HERO Clayman\" you control is targeted for an attack (even if it is face-down, but reveal it to your opponent in that case): Destroy the attacking monster and that \"Elemental HERO Clayman\", and inflict 800 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "elemental hero clayman" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
end)
