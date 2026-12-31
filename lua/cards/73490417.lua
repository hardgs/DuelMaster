-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73490417, "Jungle Dweller", function(c)
  c:continuous{
    range = { "monster" },
    description = "While there are 2 cards in the Field Zones, your opponent cannot target this card with card effects.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "hand", "grave" },
    description = "You can banish 1 LIGHT or DARK monster from your GY; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { attribute = "LIGHT", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card in its owner's possession is destroyed by an opponent's card: You can shuffle up to 2 of your Field Spells from your GY or banishment into the Deck, then you can destroy up to that many cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "banished", filter = { isFieldSpell = true }, n = { min = 1, max = 2 } }, pos = "shuffle" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
