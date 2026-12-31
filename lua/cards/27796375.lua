-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27796375, "Great Sorcerer of the Nekroz", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is Tributed by a card effect: You can add 1 Spellcaster-Type \"Nekroz\" Ritual Monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "nekroz" }, race = "Spellcaster", kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is banished: You can send 1 \"Nekroz\" monster from your Deck to the Graveyard, except \"Great Sorcerer of the Nekroz\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "nekroz" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
