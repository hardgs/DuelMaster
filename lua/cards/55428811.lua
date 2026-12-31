-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55428811, "Fifth Hope", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Target 5 \"Elemental HERO\" cards in your Graveyard; shuffle them into the Deck, then draw 2 cards (draw 3 cards instead, if you had no other cards on your side of the field and in your hand when you activated this card).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "elemental hero" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
      kit.op(g, { op = "draw", n = 3, who = "me" })
    end,
  }
end)
