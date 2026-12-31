-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84055227, "Maiden of Macabre", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each Spell Counter on it.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "both", where = "spelltrap", filter = { kind = "spell" } }, g) end },
  }
end)
