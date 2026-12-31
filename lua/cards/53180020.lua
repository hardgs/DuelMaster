-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53180020, "Exa, Enforcer of the Nekroz", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is Tributed by a card effect: You can add 1 Dragon-Type \"Nekroz\" Ritual Monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "nekroz" }, race = "Dragon", kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is banished: You can target 1 of your banished \"Nekroz\" monsters, except this card; Special Summon that monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "nekroz" }, kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
