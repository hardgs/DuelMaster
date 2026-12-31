-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76547525, "Red Wyvern", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "if a monster with higher ATK than this Synchro Summoned card is on the field: You can destroy the 1 face-up monster on the field that has the highest ATK (your choice, if tied).",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
