-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19230408, "Offerings to the Doomed", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 face-up monster on the field; destroy that target, also skip your next Draw Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
