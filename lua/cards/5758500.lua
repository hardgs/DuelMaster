-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5758500, "Soul Release", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target up to 5 cards in any GY(s); banish them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 5 }, where = "grave", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
