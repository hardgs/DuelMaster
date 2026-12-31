-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7293697, "Perfect Toon World", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can add 1 \"Toon\" card, or 1 card that mentions a \"Toon\" card by name, from your Deck to your hand. If another card's effect activates, at the start of its resolution, you can banish 1 Toon monster you control until immediately after that effect resolves (each unique origi",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "toon" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "banished", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
