-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37926346, "Steelswarm Roach", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "When a Level 5 or higher monster(s) would be Special Summoned (Quick Effect): You can detach 1 material from this card; negate the Special Summon, and if you do, destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
