-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20546916, "Botanical Lion", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each Plant-Type monster you control.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "me", where = "monster", filter = { race = "Plant", kind = "monster" } }, g) end },
  }
end)
