-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30459350, "Imperial Iron Wall", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Neither player can banish cards.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
