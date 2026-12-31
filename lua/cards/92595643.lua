-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92595643, "Fine", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Discard 2 cards.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 2, filter = {} })
    end,
  }
end)
