-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48539234, "Appropriate", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when your opponent draws a card(s) outside of either Draw Phase. After that, each time your opponent draws a card(s) outside of either Draw Phase, immediately draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "opponent" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
