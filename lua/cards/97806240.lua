-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97806240, "Forced Ceasefire", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Discard 1 card from your hand. No Trap Cards can be activated until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
