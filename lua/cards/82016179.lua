-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82016179, "Sylvan Charity", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Draw 3 cards, then, if you have a \"Sylvan\" card in your hand, reveal 2 cards from your hand including at least 1 \"Sylvan\" card, then place them on the top of the Deck in any order. Otherwise, reveal your entire hand, then place it on the top of the Deck in any order.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 3, who = "me" })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
