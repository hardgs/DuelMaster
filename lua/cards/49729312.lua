-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49729312, "Primineral Kongreat", function(c)
  c:ignition{
    range = { "hand" },
    description = "If a monster is sent from your opponent's hand or Deck to the GY (except during the Damage Step): You can Special Summon this card from your hand in face-down Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card is flipped face-up: You can target up to 2 cards on the field; destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
