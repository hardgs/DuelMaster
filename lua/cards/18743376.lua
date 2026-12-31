-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18743376, "Metaphys Tyrant Dragon", function(c)
  c:trigger{
    range = { "banished", "hand" },
    speed = 1,
    event = "banished",
    description = "If this card is banished, during the Standby Phase of the next turn: You can shuffle this banished card into the Deck; Special Summon 1 \"Metaphys\" monster from your hand, but banish it during the End Phase of the next turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "metaphys" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
