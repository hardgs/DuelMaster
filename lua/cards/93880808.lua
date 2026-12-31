-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93880808, "Arcana Triumph Joker", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this card is in your hand or GY: You can send 1 \"Queen's Knight\", \"King's Knight\", and \"Jack's Knight\" from your hand and/or face-up Monster Zone to the GY; Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK x the combined number of cards in both players' hands.",
    stat = { atk = 500 },
  }
  c:ignition{
    range = { "monster" },
    description = "You can discard 1 card; destroy all face-up cards your opponent controls with the same type (Monster, Spell, or Trap) as the discarded card.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
