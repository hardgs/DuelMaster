-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12743620, "Uni-Song Tuning", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 Tuner in either GY and 1 face-up monster on the field; banish that Tuner in the GY, then, until the end of this turn, the Level of the targeted monster on the field becomes the Level of the banished Tuner, also it is treated as a Tuner.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { kind = "monster", isTuner = true, faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "grave", filter = { isTuner = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
