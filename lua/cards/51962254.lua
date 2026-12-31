-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51962254, "Hunter Owl", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each face-up WIND monster you control.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "me", where = "monster", filter = { attribute = "WIND", kind = "monster", faceUp = true } }, g) end },
  }
end)
