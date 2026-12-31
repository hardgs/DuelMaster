-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96457619, "Xyz Veil", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Xyz Veil",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Face-up Xyz Monsters with Xyz Material cannot be targeted by card effects.",
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", isXyz = true, faceUp = true }, t, g) end,
  }
end)
