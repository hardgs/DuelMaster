-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5325424, "Dragoncarnation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 of your banished Dragon-Type monsters; add that target to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { race = "Dragon", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
