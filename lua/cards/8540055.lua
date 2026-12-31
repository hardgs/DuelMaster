-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8540055, "Trirealm Rift Blizzards", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Normal or Special Summoned: Banish (face-down) 3 cards from the top of your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "If this card is in your hand and your opponent controls more monsters than you do: You can Special Summon this card.",
    condition = function(g) return #g:monsters(g.opponent) > #g:monsters(g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can Special Summon 1 of your face-down banished Level 5 or higher \"Trirealm Rift\" monsters, also you cannot activate non-\"Trirealm Rift\" cards or effects for the rest of this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { names = { "trirealm rift" }, kind = "monster", levelMin = 5, faceUp = false }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
