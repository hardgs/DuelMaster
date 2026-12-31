-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27068117, "Overlay Regen", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 face-up Xyz Monster on the field; attach this card to it as an Xyz Material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
