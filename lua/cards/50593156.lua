-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50593156, "Sand Gambler", function(c)
  c:ignition{
    range = { "monster" },
    description = "If all 3 results are Heads, destroy all monsters on your opponent's side of the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If all 3 results are Tails, destroy all monsters on your side of the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
