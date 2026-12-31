-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8581705, "Infernalqueen Archfiend", function(c)
  c:ignition{
    range = { "monster" },
    description = "If the result is 2 or 5, negate the effect and destroy the opponent's card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
