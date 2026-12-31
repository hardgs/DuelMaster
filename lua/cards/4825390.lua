-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4825390, "Ichiroku's Ledger Book", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target up to 2 monsters your opponent controls; banish them until the End Phase, then your opponent gains 1000 LP for each monster that left the field by this effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
