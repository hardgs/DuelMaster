-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47829960, "Chaosrider Gustaph", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each card removed, until the end of your opponent's next turn.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "opponent", where = "field", filter = {} }, g) end },
  }
end)
