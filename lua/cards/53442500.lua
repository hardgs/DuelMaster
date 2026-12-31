-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53442500, "End of the Line", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If your LP are lower than 100: Draw 2 cards, then, if your LP are lower than 10, draw 2 additional cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
