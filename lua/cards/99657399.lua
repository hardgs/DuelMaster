-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99657399, "Asleep at the Switch", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent gains Life Points: Target 1 monster your opponent controls; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
