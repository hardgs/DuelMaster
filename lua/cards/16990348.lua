-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16990348, "Gladiator Beast Charge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target face-up cards on the field, up to the number of \"Gladiator Beast\" monsters you control with different names; destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
