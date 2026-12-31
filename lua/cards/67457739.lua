-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67457739, "Sinful Spoils Struggle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target any number of cards on the field (the max. number of targets on each side is the number of that player's \"Sinful Spoils\" cards that are banished or in their GY); destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = { "grave", "banished" }, who = "both", filter = { names = { "sinful spoils" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Set card is destroyed or banished by your opponent's activated effect: You can shuffle up to 2 cards from the field into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 2 } }, pos = "shuffle" })
    end,
  }
end)
