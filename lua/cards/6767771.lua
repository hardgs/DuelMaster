-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6767771, "Tearlaments Scream", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) is Normal or Special Summoned, and you control a \"Tearlaments\" monster or \"Visas Starfrost\" (except during the Damage Step): You can send the top 3 cards of your Deck to the GY, also, for the rest of this turn, all monsters your opponent controls lose 500 ATK.",
    operation = function(g)
      kit.op(g, { op = "mill", who = "me", n = 3 })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY by card effect: You can add 1 \"Tearlaments\" Trap from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "tearlaments" }, kind = "trap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
