-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35798491, "Darkbishop Archfiend", function(c)
  c:ignition{
    range = { "monster" },
    description = "If the result is 1, 3, or 6, negate the effect and destroy the opponent's card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
