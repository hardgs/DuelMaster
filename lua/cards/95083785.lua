-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95083785, "Premature Return", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Banish 1 card from your hand, then target 1 of your banished monsters; Special Summon it in face-down Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
