-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32061192, "Maliss <P> Dormouse", function(c)
  c:continuous{
    range = { "monster" },
    description = "\"Maliss\" Link Monsters that point to this card cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can activate this effect; banish 1 \"Maliss\" monster from your Deck, also for the rest of this turn, \"Maliss\" monsters you control gain 600 ATK.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "maliss" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "maliss" }, kind = "monster" }, n = { min = 1, max = 1 } }, atk = 600, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    description = "If this card is banished: You can pay 300 LP; Special Summon it, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Link Monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
