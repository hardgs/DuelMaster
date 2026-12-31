-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72992744, "Jester Lord", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this card is the only monster on the field, it gains 1000 ATK for each card in the Spell & Trap Card Zones.",
    stat = { atk = function(g, t) return 1000 * #kit.candidates({ t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap" } }, g) end },
  }
end)
