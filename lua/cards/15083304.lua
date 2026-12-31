-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15083304, "Danger! Zone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Draw 3 cards, then discard 2 cards including at least 1 \"Danger!\" card, or, if you have no \"Danger!\" cards in your hand, show your entire hand and shuffle it into the Deck. Zone\" per turn.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 3, who = "me" })
      kit.op(g, { op = "discard", n = 2, filter = { names = { "danger!" } } })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
