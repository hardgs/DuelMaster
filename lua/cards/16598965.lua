-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16598965, "Stained Glass of Light & Dark", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Apply any of the following effect(s) in sequence, depending on the Type(s) of Effect Monster you control.\n\u{25cf} Fairy: You can draw 3 cards, then place 2 cards from your hand on the bottom of your Deck in any order.\n\u{25cf} Fiend: You can make your opponent draw 1 card, then discard 1 random card, then if the",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 2, max = 2 } }, pos = "bottom" })
      kit.op(g, { op = "draw", n = 1, who = "opponent" })
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
