-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63356631, "Phoenix Wing Wind Blast", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Discard 1 card, then target 1 card your opponent controls; place that target on the top of the Deck.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
