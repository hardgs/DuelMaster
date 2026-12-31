-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9603356, "Shadowknight Archfiend", function(c)
  c:ignition{
    range = { "monster" },
    description = "If the result is 3, negate the effect and destroy the opponent's card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
