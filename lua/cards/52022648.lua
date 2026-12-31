-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52022648, "Fairy Tail - Rella", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 Spell; equip 1 Equip Spell from your hand, Deck, or GY to this card, but return that Equip Spell to the hand during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
