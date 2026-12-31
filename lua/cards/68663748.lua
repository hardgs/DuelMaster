-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68663748, "Fortune's Future", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 of your banished \"Fortune Lady\" monsters; return it to the GY, then draw 2 cards.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "fortune lady" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
