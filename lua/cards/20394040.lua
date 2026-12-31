-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20394040, "Lava Battleguard", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each \"Swamp Battleguard\" you control.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "swamp battleguard" } } }, g) end },
  }
end)
