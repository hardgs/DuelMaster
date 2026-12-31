-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45688586, "Karakuri Spider", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card attacks a DARK monster, destroy the attack target after damage calculation.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
