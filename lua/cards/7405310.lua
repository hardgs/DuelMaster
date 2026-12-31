-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7405310, "Extra Gate", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Declare a Level between 1 and 12; your opponent banishes 1 monster of that Level from their Extra Deck. If your opponent does not have a monster of that Level in their Extra Deck, you discard 1 card.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
