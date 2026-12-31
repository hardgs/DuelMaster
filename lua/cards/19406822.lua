-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19406822, "Kotodama", function(c)
  c:ignition{
    range = { "monster" },
    description = "If there are face-up monsters with the same name on the field, destroy those monsters.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
