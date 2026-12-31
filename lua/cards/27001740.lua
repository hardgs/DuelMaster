-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27001740, "Farm Delivery", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control a Normal Monster: Target up to 3 of your banished Normal Monsters; shuffle them into the Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "banished", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
