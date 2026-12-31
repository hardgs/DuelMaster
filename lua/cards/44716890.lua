-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44716890, "Toll Hike", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each player must send 1 card from their hand to the GY to declare an attack.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
