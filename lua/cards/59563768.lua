-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59563768, "Tenshin", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 400 ATK for each face-up Level 2 monster you control.",
    stat = { atk = function(g, t) return 400 * #kit.candidates({ t = "cards", who = "me", where = "monster", filter = { kind = "monster", level = 2, faceUp = true } }, g) end },
  }
end)
