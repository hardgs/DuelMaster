-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66149377, "Magical Musket - Dancing Needle", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Magical Musket\" monster: Target up to 3 cards in the GYs; banish them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
