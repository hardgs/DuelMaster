-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98266377, "Elemental HERO Heat", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each \"Elemental HERO\" monster you control.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "me", where = "monster", filter = { names = { "elemental hero" }, kind = "monster" } }, g) end },
  }
end)
