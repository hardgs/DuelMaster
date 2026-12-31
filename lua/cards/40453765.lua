-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40453765, "Swamp Battleguard", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each \"Lava Battleguard\" you control.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "lava battleguard" } } }, g) end },
  }
end)
