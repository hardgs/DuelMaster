-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90434926, "Veil of Darkness", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During your Draw Phase, if you draw a DARK monster(s): You can reveal any number of them; send them to the GY, then you can draw 1 more card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
