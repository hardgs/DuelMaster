-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11110218, "Terrors of the Underroot", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target up to 5 cards in your opponent's GY and the same number of your opponent's banished cards; banish those targets from their GY, and if you do, return those banished targets to the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 5 }, where = { "grave", "banished" }, who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
