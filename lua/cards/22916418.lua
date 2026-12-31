-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22916418, "Mantman the Ultrahuman", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls a face-up card you own: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "During the End Phase, if this card was Normal or Special Summoned this turn: You can place this card on the bottom of the Deck, then you can return 1 face-up card on the field you own to your hand.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
