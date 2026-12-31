-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46652477, "The Transmigration Prophecy", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 2 cards in the GY(s); shuffle those targets into the Deck(s).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
