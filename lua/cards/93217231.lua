-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93217231, "Offering to the Snake Deity", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up Reptile-Type monster you control and 2 cards your opponent controls; destroy all three targets.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { race = "Reptile", kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
