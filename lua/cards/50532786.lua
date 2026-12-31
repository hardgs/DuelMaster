-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50532786, "Jawsman", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each face-up WATER monster you control, except this card.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "me", where = "monster", filter = { attribute = "WATER", kind = "monster", faceUp = true } }, g) end },
  }
end)
