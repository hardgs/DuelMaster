-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39103226, "Weighbridge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If your opponent controls 2 or more monsters than you do: Your opponent must send monsters they control to the GY so they only control 1 monster.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
