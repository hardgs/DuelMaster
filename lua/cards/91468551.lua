-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91468551, "Temple of the Sun", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Temple of the Sun",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Face-up monsters you control that were Special Summoned from the Graveyard gain 300 ATK.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", faceUp = true }, t, g) end,
  }
end)
