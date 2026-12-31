-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88789641, "Hallowed Life Barrier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Discard 1 card from your hand. This turn, any damage you take from your opponent's cards and effects becomes 0.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
