-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30683373, "Shield Crush", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Defense Position monster on the field; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
