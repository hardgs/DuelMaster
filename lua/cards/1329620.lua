-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1329620, "Tearlaments Cryme", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "When a Spell/Trap Card, or monster effect, is activated, while you control a \"Tearlaments\" monster or \"Visas Starfrost\": Negate the activation, and if you do, shuffle that card into the Deck, then send 1 monster from your hand to the GY.",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 3,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is sent to the GY by card effect: You can target 1 of your banished \"Tearlaments\" monsters; add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "tearlaments" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
