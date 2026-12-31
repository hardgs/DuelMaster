-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89547299, "Power Injector", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn you can pay 600 Life Points to have all face-up Psychic-Type monsters gain 500 ATK during this turn.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return kit.matches({ race = "Psychic", kind = "monster", faceUp = true }, t, g) end,
  }
end)
