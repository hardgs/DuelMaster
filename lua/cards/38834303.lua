-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38834303, "Counter Cleaner", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 500 Life Points. Remove all counters from the field.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "removeAll", kind = "all", n = 1, sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
