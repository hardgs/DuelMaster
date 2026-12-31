-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35761342, "Trirealm Rift Hollows", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Normal or Special Summoned: Banish (face-down) 1 card from the top of your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "If this card is in your hand and you control no monsters: You can Special Summon this card.",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can add up to 2 of your face-down banished \"Trirealm Rift\" monsters with different names to your hand, except \"Trirealm Rift Hollows\", also you cannot activate non-\"Trirealm Rift\" cards or effects for the rest of this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
