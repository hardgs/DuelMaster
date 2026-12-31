-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33700664, "Trirealm Rift Vilvortex", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can add 1 of your face-down banished \"Trirealm Rift\" cards to your hand, except \"Trirealm Rift Vilvortex\". During your turn, while you control a Level 5 or higher \"Trirealm Rift\" monster and have no cards in your Deck, your opponent cannot activate cards or effects.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
end)
