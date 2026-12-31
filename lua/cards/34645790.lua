-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34645790, "Trirealm Rift Blaze", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Normal or Special Summoned: Banish (face-down) 4 cards from the top of your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field", "hand" },
    speed = 1,
    event = "special_summoned",
    description = "If your opponent Special Summons a monster(s) (except during the Damage Step): You can Special Summon this card from your hand.",
    condition = function(g) return (g.event.player ~= g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your opponent's Main Phase (Quick Effect): You can Special Summon 1 of your face-down banished Level 5 or higher \"Trirealm Rift\" monsters, also you cannot activate non-\"Trirealm Rift\" cards or effects for the rest of this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { names = { "trirealm rift" }, kind = "monster", levelMin = 5, faceUp = false }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
