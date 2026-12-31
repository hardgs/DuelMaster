-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68319538, "Cosmic Fortress Gol'gar", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can remove 2 A-Counters from anywhere on the field to destroy 1 card your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "A", n = 2, sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
