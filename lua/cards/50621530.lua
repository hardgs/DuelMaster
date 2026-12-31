-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50621530, "Powered Tuner", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each face-up Tuner monster on the field.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "both", where = "monster", filter = { kind = "monster", isTuner = true, faceUp = true } }, g) end },
  }
end)
