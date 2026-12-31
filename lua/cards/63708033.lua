-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63708033, "Vernusylph and the Flower Buds", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target face-up cards your opponent controls, up to the number of EARTH monsters you control with different names that were Special Summoned from the GY; return EARTH monsters you control to the hand equal to the number of targets, and if you returned at least 1 to the hand, return the targeted cards",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { attribute = "EARTH", kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "me", where = "monster", filter = { attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
