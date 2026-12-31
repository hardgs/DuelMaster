-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58441120, "Harmonic Waves", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 face-up monster on the field; it becomes Level 4 until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
