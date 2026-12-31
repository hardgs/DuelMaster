-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5915629, "The Gift of Greed", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Your opponent draws 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "opponent" })
    end,
  }
end)
