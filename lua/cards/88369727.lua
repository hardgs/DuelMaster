-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88369727, "Foolish Return", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Select 1 card in your opponent's Graveyard. Return it to the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
