-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54199839, "Metaphys Ascension", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Discard 1 \"Metaphys\" card; draw 1 card, then you can banish 1 \"Metaphys\" monster from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "metaphys" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "metaphys" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 2,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is banished: You can add 1 \"Metaphys\" card from your Deck to your hand, except \"Metaphys Ascension\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "metaphys" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
