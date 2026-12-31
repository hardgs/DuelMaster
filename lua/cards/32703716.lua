-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32703716, "Fish and Kicks", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you have 3 or more banished Fish, Sea Serpent, or Aqua-Type monsters: Target 1 card on the field; banish it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
