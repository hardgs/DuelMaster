-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66604523, "Xyz Reversal", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up Xyz Monster your opponent controls and 1 face-up Xyz Monster you control; switch control of both monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
