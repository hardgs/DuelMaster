-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43575579, "Afterglow", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish this card, and as many \"Afterglow\" from your hand, Deck, GY, and face-up field as possible, then shuffle 1 of your banished \"Afterglow\" into the Deck. During your next Draw Phase, reveal the card you draw for your normal draw, and inflict 4000 damage to your opponent if it is \"Afterglow\".",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "banished", filter = { names = { "afterglow" } }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "damage", n = 4000, who = "opponent" })
    end,
  }
end)
