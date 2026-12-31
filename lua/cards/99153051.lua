-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99153051, "Ragnaraika the Evil Seed", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Special Summon this card (from your hand) by sending 1 Insect, Plant, or Reptile monster from your hand to the GY.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add to your hand up to 2 different \"Ragnaraika\" cards of yours that are banished and/or in your Deck, except \"Ragnaraika the Evil Seed\", then banish 1 card from your hand, also you cannot Special Summon for the rest of this turn, except Insect, Pla",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
