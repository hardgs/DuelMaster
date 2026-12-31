-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16528181, "King's Sarcophagus", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "\"Horus\" monsters you control cannot be destroyed by card effects that do not target them. You can send 1 card from your hand to the GY; send 1 \"Horus\" monster from your Deck to the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "hand" }, who = "me", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "horus" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "at the start of the Damage Step, if your \"Horus\" monster battles an opponent's monster: You can send that opponent's monster to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
