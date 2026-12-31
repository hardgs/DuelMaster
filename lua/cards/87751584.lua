-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87751584, "Gatling Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can toss a coin 3 times and destroy as many monsters on the field as possible, but not more than the number of heads.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
