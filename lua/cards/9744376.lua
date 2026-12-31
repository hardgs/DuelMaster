-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9744376, "Good Goblin Housekeeping", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Draw cards equal to the number of \"Good Goblin Housekeeping\" cards in your Graveyard +1, then select 1 card from your hand and return it to the bottom of your Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
