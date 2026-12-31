-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81566151, "Elemental HERO Flare Neos", function(c)
  c:continuous{
    range = { "monster" },
    description = "(You do not use \"Polymerization\".) This card gains 400 ATK for each Spell/Trap Card on the field.",
    stat = { atk = function(g, t) return 400 * #kit.candidates({ t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap" } }, g) end },
  }
end)
