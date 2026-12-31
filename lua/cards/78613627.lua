-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78613627, "Des Kangaroo", function(c)
  c:ignition{
    range = { "monster" },
    description = "If the ATK of a monster that attacks this monster in Defense Position is lower than the DEF of this card, destroy the attacking monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
