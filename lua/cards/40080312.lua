-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40080312, "Elemental HERO Nebula Neos", function(c)
  c:ignition{
    range = { "monster" },
    description = "(You do not use \"Polymerization\".) If this card is Special Summoned from the Extra Deck: Draw cards equal to the number of cards your opponent controls, then negate the effects of 1 face-up card on the field until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase: Shuffle this card into the Extra Deck, and if you do, banish all cards on the field face-down.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = false }, n = { min = 1, max = 99, all = true } }, faceDown = true })
    end,
  }
end)
