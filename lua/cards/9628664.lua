-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9628664, "Iris, the Earth Mother", function(c)
  c:ignition{
    range = { "monster" },
    description = "After a Chain with 3 or more Links resolves, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
