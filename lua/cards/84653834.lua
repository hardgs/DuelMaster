-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84653834, "ESP Amplifier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "ESP Amplifier",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All face-up Psychic-Type monsters you controlled when this card was activated gain 300 ATK for each of your Psychic-Type monsters that is removed from play when this card resolves.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return kit.matches({ race = "Psychic", kind = "monster", faceUp = true }, t, g) end,
  }
end)
