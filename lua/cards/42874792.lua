-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42874792, "Wind-Up Rabbit", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can target 1 \"Wind-Up\" monster you control; banish it until your next Standby Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "wind-up" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
