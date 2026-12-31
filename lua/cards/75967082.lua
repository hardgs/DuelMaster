-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75967082, "Short Circuit", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate only if you control 3 or more \"Batteryman\" monsters. Destroy all cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
