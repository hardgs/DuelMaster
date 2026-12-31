-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85754829, "Worm Gulse", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each Worm Counter on it.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = {} }, g) end },
  }
end)
