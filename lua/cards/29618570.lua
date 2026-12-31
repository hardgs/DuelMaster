-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29618570, "Gray Wing", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Discard 1 card from your hand during your Main Phase 1. This monster can attack twice during the Battle Phase of this turn.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
