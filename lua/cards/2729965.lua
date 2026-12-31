-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2729965, "Hey, Space Trunade!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Return up to 2 cards from the field to the hand, then each player places cards from their hand on the bottom of their Deck, in any order, equal to the number returned to their hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 2 } } })
    end,
  }
end)
