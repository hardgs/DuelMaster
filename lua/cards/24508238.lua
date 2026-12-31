-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24508238, "D.D. Crow", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "You can discard this card to the GY, then target 1 card in your opponent's GY; banish that target.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
