-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52417194, "Heavy Slump", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If your opponent has 8 or more cards in their hand: They shuffle their entire hand into the Deck, then draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
