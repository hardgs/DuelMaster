-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73262676, "\"A\" Cell Scatter Burst", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Select 1 face-up \"Alien\" monster you control. Destroy it and distribute new A-Counters equal to its Level among your opponent's face-up monsters.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
