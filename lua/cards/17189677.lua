-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17189677, "Snake Rain", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 card. Select 4 Reptile-Type monsters from your Deck and send them to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
