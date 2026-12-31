-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16366810, "Yellow Duston", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card on the field is destroyed: The controller targets 1 monster in their Graveyard; shuffle that target into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
