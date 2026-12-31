-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99469936, "Full Armored Crystalzero Lancer", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can also Xyz Summon this card by using a Rank 5 WATER Xyz Monster you control as the Xyz Material.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { attribute = "WATER", kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "(Xyz Materials attached to that monster also become Xyz Materials on this card.) This card gains 500 ATK for each Xyz Material attached to it.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = { isXyz = true } }, g) end },
  }
end)
