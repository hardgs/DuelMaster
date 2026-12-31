-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34002992, "Rainbow Life", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Discard 1 card. Until the end of this turn, whenever you would take damage you gain that amount of Life Points instead.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
