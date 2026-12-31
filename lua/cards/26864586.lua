-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26864586, "Resonance Device", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 2 face-up monsters you control with the same Type and Attribute; change one of their Levels to the current Level of the other, until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
